<div align="center">

<h1>vortex</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-2E3440?style=flat-square"></a>
<img alt="lang" src="https://img.shields.io/badge/lang-SV-4C6A92?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>Georgia Tech's Vortex, the open-source RISC-V GPGPU, taken as a black box.</sub>

</div>

<hr>

<h3>Configuration</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Knob</small></th><th align="center" valign="middle"><small>Default</small></th><th align="center" valign="middle"><small>Type / Domain</small></th><th align="center" valign="middle"><small>Description</small></th></tr>
<tr><td align="center" valign="middle"><small><code>xlen</code></small></td><td align="center" valign="middle"><small><code>32</code></small></td><td align="center" valign="middle"><small><code>[32, 64]</code></small></td><td align="center" valign="middle"><small>Parameter xlen</small></td></tr>
<tr><td align="center" valign="middle"><small><code>numClusters</code></small></td><td align="center" valign="middle"><small><code>1</code></small></td><td align="center" valign="middle"><small><code>[1, 4]</code></small></td><td align="center" valign="middle"><small>Parameter numClusters</small></td></tr>
<tr><td align="center" valign="middle"><small><code>numCores</code></small></td><td align="center" valign="middle"><small><code>1</code></small></td><td align="center" valign="middle"><small><code>[1, 8]</code></small></td><td align="center" valign="middle"><small>Parameter numCores</small></td></tr>
<tr><td align="center" valign="middle"><small><code>numWarps</code></small></td><td align="center" valign="middle"><small><code>4</code></small></td><td align="center" valign="middle"><small><code>[2, 4, 8, 16, 32]</code></small></td><td align="center" valign="middle"><small>Parameter numWarps</small></td></tr>
<tr><td align="center" valign="middle"><small><code>numThreads</code></small></td><td align="center" valign="middle"><small><code>4</code></small></td><td align="center" valign="middle"><small><code>[2, 4, 8, 16, 32]</code></small></td><td align="center" valign="middle"><small>Parameter numThreads</small></td></tr>
<tr><td align="center" valign="middle"><small><code>l2</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle l2</small></td></tr>
<tr><td align="center" valign="middle"><small><code>l3</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle l3</small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint vortex
$ ran test vortex
$ ran export vortex -f rdl
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
