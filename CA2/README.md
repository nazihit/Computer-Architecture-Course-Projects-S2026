# Multicycle RISC-V core

[Computer Architecture](../) · CA2 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

The [datapath](Source/rtl/Datapath.sv) routes instruction fetches and data accesses through the same memory. Intermediate registers preserve values as the [controller](Source/rtl/mainController.sv) moves between fetch, decode, execution and write-back.

[Source](Source/) · [Assignment](Description/CA2-Assignment.pdf) · [Report](Report/CA2-Report.pdf) · [Results](Report/Results/)

**Skills practiced** · Finite-state control · Hardware reuse · Intermediate registers · SystemVerilog

[InstData.txt](Source/rtl/InstData.txt) stores instructions first. The `@80` directive places the array at word index 128, or byte address `0x200`. The [testbench](Source/rtl/TB.sv) prints those ten words after the run. The assembly listing describes the algorithm with an array base of zero. Use the supplied memory image for this core, since its initial instruction loads the relocated base.

## Simulate with Icarus Verilog

From `CA2/`, run the following commands.

```sh
cd Source/rtl
iverilog -g2012 -s TB -o sort.vvp *.sv
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](Source/program/sort.c). Keep `Source/rtl` as the working directory so the memory files resolve.

The [submitted bench](Report/SubmittedBench/) stops for waveform inspection. The version under `Source/rtl` prints the final array and exits. Use one bench at a time.

![Multicycle RISC-V core datapath](Report/datapath.jpg)
