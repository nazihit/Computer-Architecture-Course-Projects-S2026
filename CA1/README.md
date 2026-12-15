# Single-cycle RISC-V core

[Computer Architecture](../) · CA1 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

The [processor](rtl/riscv_cpu.v) connects a combinational [controller](rtl/controller.v) to a datapath with separate instruction and data memories. One instruction passes through fetch, decode, execution and write-back in a single cycle. The sort exercises loads, signed comparisons, branches and stores.

[Assignment](Assignment.pdf) · [Results](results/)

**Skills practiced**  
Datapath design · Combinational control · Signed comparisons · Verilog simulation

[The testbench](rtl/tb_processor.v) starts the clock, releases reset and reads the first ten words of data memory at the end of the run. The memory images are `instructions.mem` and `data.mem`.

## Simulate with Icarus Verilog

```sh
cd rtl
iverilog -g2012 -s tb_processor -o sort.vvp *.v
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](program/sort.c). Run from `rtl/` so the memory file paths resolve.

![Single-cycle RISC-V core datapath](datapath.png)
