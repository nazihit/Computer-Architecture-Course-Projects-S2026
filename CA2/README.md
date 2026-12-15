# Multicycle RISC-V core

[Computer Architecture](../) · CA2 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

The [datapath](rtl/Datapath.sv) routes instruction fetches and data accesses through the same memory. Intermediate registers preserve values as the [controller](rtl/mainController.sv) moves between fetch, decode, execution and write-back.

[Assignment](Assignment.pdf) · [Report](Report.pdf) · [Results](results/)

**Skills practiced**  
Finite-state control · Hardware reuse · Intermediate registers · SystemVerilog

[InstData.txt](rtl/InstData.txt) stores instructions first. The `@80` directive places the array at word index 128, or byte address `0x200`. The [testbench](rtl/TB.sv) prints those ten words after the run. The assembly listing describes the algorithm with an array base of zero. Use the supplied memory image for this core, since its initial instruction loads the relocated base.

## Simulate with Icarus Verilog

```sh
cd rtl
iverilog -g2012 -s TB -o sort.vvp *.sv
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](program/sort.c). Run from `rtl/` so the memory file paths resolve.

![Multicycle RISC-V core datapath](datapath.jpg)
