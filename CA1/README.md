# Single-cycle RISC-V core

[Computer Architecture](../) · CA1 · Team project · University of Tehran · Spring 2026 (بهار ۱۴۰۵)

The [processor](Source/rtl/riscv_cpu.v) connects a combinational [controller](Source/rtl/controller.v) to a datapath with separate instruction and data memories. One instruction passes through fetch, decode, execution and write-back in a single cycle. The sort exercises loads, signed comparisons, branches and stores.

[Source](Source/) · [Assignment](Description/CA1-Assignment.pdf) · [Results](Report/Results/)

**Skills practiced** · Datapath design · Combinational control · Signed comparisons · Verilog simulation

[The testbench](Source/rtl/tb_processor.v) starts the clock, releases reset and reads the first ten words of data memory at the end of the run. The memory images are `instructions.mem` and `data.mem`.

## Simulate with Icarus Verilog

From `CA1/`, run the following commands.

```sh
cd Source/rtl
iverilog -g2012 -s tb_processor -o sort.vvp *.v
vvp sort.vvp
```

The expected final line of data is `Sorted array: -20 -12 -5 -1 0 7 18 33 50 85`. Compare it with the [C reference](Source/program/sort.c). Keep `Source/rtl` as the working directory so the memory files resolve.

The [submitted bench](Report/SubmittedBench/) stops for waveform inspection. The version under `Source/rtl` prints the final array and exits. Use one bench at a time.

![Single-cycle RISC-V core datapath](Report/datapath.png)
