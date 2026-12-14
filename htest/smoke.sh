#!/usr/bin/env bash
set -euo pipefail
out="${1:-/tmp/vortex_smoke}"
mkdir -p "$out"
root="$(cd "$(dirname "$0")/.." && pwd)"

VERILATOR_BIN=""
for cand in "${VERILATOR:-}" "$HOME/tools/oss-cad-suite/bin/verilator" "$(command -v verilator 2>/dev/null || true)"; do
  if [ -n "$cand" ] && [ -x "$cand" ]; then
    ver="$("$cand" --version | awk '{print $2}' | head -1)"
    maj="${ver%%.*}"
    rest="${ver#*.}"; min="${rest%%.*}"
    if [ "${maj:-0}" -gt 5 ] || { [ "${maj:-0}" -eq 5 ] && [ "${min:-0}" -ge 50 ]; }; then
      VERILATOR_BIN="$cand"
      break
    fi
  fi
done
if [ -z "$VERILATOR_BIN" ]; then
  mkdir -p "$HOME/tools"
  if [ ! -x "$HOME/tools/oss-cad-suite/bin/verilator" ]; then
    curl -fsSL -o /tmp/oss-cad-suite.tgz "https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2026-12-08/oss-cad-suite-linux-x64-20261208.tgz"
    tar -xzf /tmp/oss-cad-suite.tgz -C "$HOME/tools"
    rm -f /tmp/oss-cad-suite.tgz
  fi
  VERILATOR_BIN="$HOME/tools/oss-cad-suite/bin/verilator"
fi

V="$root/third_party/vortex"
R="$V/hw/rtl"
if [ ! -f "$root/build/vx/32/vortex.f" ]; then
  O="$root/build/vx/32"
  mkdir -p "$O"
  XLEN=32 python3 "$V/ci/gen_config.py" --config "$V/VX_config.toml" --output "$O/VX_config.vh" --format verilog
  XLEN=32 python3 "$V/ci/gen_config.py" --config "$V/VX_types.toml" --output "$O/VX_types.vh" --format verilog --resolved
  { echo "+incdir+$O"; echo "+incdir+$V/sw"; echo "+incdir+$V/hw/dpi"
    for d in $(find "$R" -type d | sort); do echo "+incdir+$d"; echo "-y $d"; done
    echo "-y $V/hw/syn/libs/no_mem"; echo "+libext+.sv+.v"; } > "$O/vortex.f"
fi

"$VERILATOR_BIN" --binary --timing -j 0 \
  -Wno-lint -Wno-SELRANGE -Wno-REDEFMACRO -Wno-UNOPTFLAT -Wno-BLKANDNBLK \
  -Wno-BLKSEQ -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC -Wno-CASEINCOMPLETE -Wno-IMPLICIT \
  -Wno-ASCRANGE -Wno-LITENDIAN -Wno-PROCASSINIT -Wno-fatal \
  --Mdir "$out/obj" -o "$out/sim" --top-module tb_smoke \
  -DSYNTHESIS=1 -DASIC=1 -DYOSYS=1 \
  -DVX_CFG_XLEN=32 -DVX_CFG_XLEN_32 \
  -DVX_CFG_NUM_CLUSTERS=1 -DVX_CFG_NUM_CORES=1 \
  -DVX_CFG_NUM_WARPS=4 -DVX_CFG_NUM_THREADS=4 \
  -DVX_CFG_FPU_TYPE_STD=1 -DVX_CFG_TCU_TYPE_TFR=1 \
  -f "$root/build/vx/32/vortex.f" \
  "$V/hw/rtl/VX_gpu_pkg.sv" \
  "$V/hw/rtl/fpu/VX_fpu_pkg.sv" \
  "$V/hw/rtl/VX_trace_pkg.sv" \
  "$V/hw/rtl/vm/VX_tlb_pkg.sv" \
  "$V/hw/rtl/Vortex.sv" \
  "$root/htest/tb_smoke.sv"

"$out/sim" | tee "$out/sim.log"
grep -q "^VORTEX_SMOKE_PASS " "$out/sim.log"
