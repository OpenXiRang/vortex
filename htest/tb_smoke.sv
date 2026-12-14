`timescale 1ns/1ps
`include "VX_define.vh"

module tb_smoke;
  import VX_gpu_pkg::*;

  reg clk = 1'b0;
  always #5 clk = ~clk;

  reg reset = 1'b1;
  wire                             mem_req_valid [VX_MEM_PORTS];
  wire                             mem_req_rw [VX_MEM_PORTS];
  wire [VX_MEM_BYTEEN_WIDTH-1:0]   mem_req_byteen [VX_MEM_PORTS];
  wire [VX_MEM_ADDR_WIDTH-1:0]     mem_req_addr [VX_MEM_PORTS];
  wire [VX_MEM_DATA_WIDTH-1:0]     mem_req_data [VX_MEM_PORTS];
  wire [VX_MEM_TAG_WIDTH-1:0]      mem_req_tag [VX_MEM_PORTS];
  reg                              mem_req_ready [VX_MEM_PORTS];
  reg                              mem_rsp_valid [VX_MEM_PORTS];
  reg  [VX_MEM_DATA_WIDTH-1:0]     mem_rsp_data [VX_MEM_PORTS];
  reg  [VX_MEM_TAG_WIDTH-1:0]      mem_rsp_tag [VX_MEM_PORTS];
  wire                             mem_rsp_ready [VX_MEM_PORTS];

  reg                              dcr_req_valid = 1'b0;
  reg                              dcr_req_rw    = 1'b0;
  reg  [VX_DCR_ADDR_WIDTH-1:0]     dcr_req_addr  = '0;
  reg  [VX_DCR_DATA_WIDTH-1:0]     dcr_req_data  = '0;
  wire                             dcr_rsp_valid;
  wire [VX_DCR_DATA_WIDTH-1:0]     dcr_rsp_data;

  reg                              cp_mem_req_valid = 1'b0;
  reg                              cp_mem_req_rw = 1'b0;
  reg                              cp_mem_req_noalloc = 1'b0;
  reg  [CP_MEM_ADDR_WIDTH-1:0]     cp_mem_req_addr = '0;
  reg  [CP_MEM_DATA_SIZE*8-1:0]    cp_mem_req_data = '0;
  reg  [CP_MEM_DATA_SIZE-1:0]      cp_mem_req_byteen = '0;
  reg  [CP_MEM_TAG_WIDTH-1:0]      cp_mem_req_tag = '0;
  wire                             cp_mem_req_ready;
  wire                             cp_mem_rsp_valid;
  wire [CP_MEM_DATA_SIZE*8-1:0]    cp_mem_rsp_data;
  wire [CP_MEM_TAG_WIDTH-1:0]      cp_mem_rsp_tag;
  reg                              cp_mem_rsp_ready = 1'b1;

  reg                              start = 1'b0;
  wire                             busy;

  integer i;
  initial begin
    for (i = 0; i < VX_MEM_PORTS; i = i + 1) begin
      mem_req_ready[i] = 1'b1;
      mem_rsp_valid[i] = 1'b0;
      mem_rsp_data[i]  = '0;
      mem_rsp_tag[i]   = '0;
    end
  end

  Vortex dut (
    .clk(clk),
    .reset(reset),
    .mem_req_valid(mem_req_valid),
    .mem_req_rw(mem_req_rw),
    .mem_req_byteen(mem_req_byteen),
    .mem_req_addr(mem_req_addr),
    .mem_req_data(mem_req_data),
    .mem_req_tag(mem_req_tag),
    .mem_req_ready(mem_req_ready),
    .mem_rsp_valid(mem_rsp_valid),
    .mem_rsp_data(mem_rsp_data),
    .mem_rsp_tag(mem_rsp_tag),
    .mem_rsp_ready(mem_rsp_ready),
    .dcr_req_valid(dcr_req_valid),
    .dcr_req_rw(dcr_req_rw),
    .dcr_req_addr(dcr_req_addr),
    .dcr_req_data(dcr_req_data),
    .dcr_rsp_valid(dcr_rsp_valid),
    .dcr_rsp_data(dcr_rsp_data),
    .cp_mem_req_valid(cp_mem_req_valid),
    .cp_mem_req_rw(cp_mem_req_rw),
    .cp_mem_req_noalloc(cp_mem_req_noalloc),
    .cp_mem_req_addr(cp_mem_req_addr),
    .cp_mem_req_data(cp_mem_req_data),
    .cp_mem_req_byteen(cp_mem_req_byteen),
    .cp_mem_req_tag(cp_mem_req_tag),
    .cp_mem_req_ready(cp_mem_req_ready),
    .cp_mem_rsp_valid(cp_mem_rsp_valid),
    .cp_mem_rsp_data(cp_mem_rsp_data),
    .cp_mem_rsp_tag(cp_mem_rsp_tag),
    .cp_mem_rsp_ready(cp_mem_rsp_ready),
    .start(start),
    .busy(busy)
  );

  initial begin
    repeat (6) @(posedge clk);
    reset = 1'b0;
    repeat (4) @(posedge clk);
    if (busy !== 1'b0) $fatal(1, "FAIL: busy high after reset");
    @(posedge clk);
    dcr_req_valid <= 1'b1;
    dcr_req_rw    <= 1'b1;
    dcr_req_addr  <= 'h1;
    dcr_req_data  <= 32'h8000_0000;
    @(posedge clk);
    dcr_req_valid <= 1'b0;
    dcr_req_rw    <= 1'b0;
    repeat (8) @(posedge clk);
    if (busy !== 1'b0) $fatal(1, "FAIL: unexpected busy after DCR write");
    $display("VORTEX_SMOKE_PASS busy=%0d", busy);
    $finish;
  end
endmodule
