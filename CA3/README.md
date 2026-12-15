# Five-stage RISC-V pipeline

[Computer Architecture](../) · CA3 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

Pipeline registers separate fetch, decode, execute, memory and write-back. The [hazard unit](Source/rtl/HazardUnit.v) forwards operands from later stages, stalls fetch and decode on load-use dependencies, and flushes younger instructions after a control-flow redirect.

[Source](Source/) · [Assignment](Description/CA3-Assignment.pdf) · [Report](Report/CA3-Report.pdf) · [Results](Report/Results/)

**Skills practiced** · Pipelining · Hazard detection · Operand forwarding · Branch handling

The inner loop of [the sort](Source/program/sort_instructions.s) places loads close to their dependent comparison. Follow `forwardAE`, `forwardBE`, `stallF` and `flushE` alongside the [datapath](Source/rtl/RISC_V_Datapath.v) to see how the core preserves the program result.

## Simulate with Icarus Verilog

From `CA3/`, run the following commands.

```sh
cd Source/rtl
iverilog -g2012 -s TB -o sort.vvp *.v
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](Source/program/sort.c). Keep `Source/rtl` as the working directory so the memory files resolve.

The [submitted bench](Report/SubmittedBench/) stops for waveform inspection. The version under `Source/rtl` prints the final array and exits. Use one bench at a time.

![Five-stage RISC-V pipeline datapath](Report/datapath.jpg)
