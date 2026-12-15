# Computer Architecture

**University of Tehran** · Spring 2026 (بهار ۱۴۰۵)

Four written assignments cover arithmetic, processor design and performance. Three team projects run the same signed bubble sort on a single-cycle core, a multicycle core and a five-stage RISC-V pipeline.

## Computer assignments

| Assignment | Focus | Materials |
| --- | --- | --- |
| [CA1 · Single-cycle RISC-V core](CA1/) | Execute each instruction in one cycle with separate instruction and data memories. | [Source](CA1/Source/) · [Assignment](CA1/Description/CA1-Assignment.pdf) · [Waveforms and output](CA1/Report/Results/) |
| [CA2 · Multicycle RISC-V core](CA2/) | Schedule instruction fetch and data access through one memory and reuse the ALU across states. | [Source](CA2/Source/) · [Assignment](CA2/Description/CA2-Assignment.pdf) · [Report](CA2/Report/CA2-Report.pdf) |
| [CA3 · Five-stage RISC-V pipeline](CA3/) | Handle data dependencies with forwarding and stalls, then flush instructions on a redirect. | [Source](CA3/Source/) · [Assignment](CA3/Description/CA3-Assignment.pdf) · [Report](CA3/Report/CA3-Report.pdf) |

## Written assignments

| Assignment | Topics | Files |
| --- | --- | --- |
| [HW1 · Binary arithmetic and adder delay](HW1/) | Derive a two’s-complement identity and estimate delay in a 16-bit carry-lookahead adder and several 40-bit carry-skip designs. | [Questions](HW1/Assignment.pdf) · [Solution](HW1/Solution.pdf) |
| [HW2 · Extending a RISC-V datapath](HW2/) | Translate an array maximum search from C to RISC-V. Modify the datapath and control signals to support LUI and a store with address update. | [Questions](HW2/Assignment.pdf) · [Solution](HW2/Solution.pdf) |
| [HW3 · Processor performance](HW3/) | Compare hardware floating-point operations with integer emulation using an instruction mix and cycle counts. Trace the control changes for additional instructions. | [Questions](HW3/Assignment.pdf) · [Solution](HW3/Solution.pdf) |
| [HW4 · Timing a pipelined loop](HW4/) | Trace a loop with loads, arithmetic, conditional branches and stores. Count stalls and compare execution times with and without forwarding. | [Questions](HW4/Assignment.pdf) · [Solution](HW4/Solution.pdf) |

## Where to start

Follow a load and its dependent comparison through the [single-cycle datapath](CA1/Source/rtl/datapath.v), [multicycle controller](CA2/Source/rtl/mainController.sv) and [pipeline hazard unit](CA3/Source/rtl/HazardUnit.v).

## Running the examples

Icarus Verilog may warn about short initialization files because the examples populate only part of each memory. All three simulations produced `-20 -12 -5 -1 0 7 18 33 50 85`. For a software reference, compile `Source/program/sort.c` in any project. The testbenches run for fixed intervals, so their stop times are unsuitable for comparing instruction throughput.
