# Five-stage RISC-V pipeline

[Computer Architecture](../) · CA3 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

Pipeline registers separate fetch, decode, execute, memory and write-back. The [hazard unit](rtl/HazardUnit.v) forwards operands from later stages, stalls fetch and decode on load-use dependencies, and flushes younger instructions after a control-flow redirect.

[Assignment](Assignment.pdf) · [Report](Report.pdf) · [Results](results/)

**Skills practiced**  
Pipelining · Hazard detection · Operand forwarding · Branch handling

The inner loop of [the sort](program/sort_instructions.s) places loads close to their dependent comparison. Follow `forwardAE`, `forwardBE`, `stallF` and `flushE` alongside the [datapath](rtl/RISC_V_Datapath.v) to see how the core preserves the program result.

## Simulate with Icarus Verilog

```sh
cd rtl
iverilog -g2012 -s TB -o sort.vvp *.v
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](program/sort.c). Run from `rtl/` so the memory file paths resolve.

![Five-stage RISC-V pipeline datapath](datapath.jpg)
