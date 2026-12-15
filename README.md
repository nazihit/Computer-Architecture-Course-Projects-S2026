# Computer Architecture

**University of Tehran** · Spring 2026 (بهار ۱۴۰۵)

This team project runs the same signed bubble sort on three implementations of a RISC-V instruction subset. Each version changes how instructions use the hardware, from a single pass through the datapath to five overlapping pipeline stages.

## Projects

| Project | What it does | Key skills |
| --- | --- | --- |
| [CA1 · Single-cycle RISC-V core](CA1/) | Execute each instruction in one cycle with separate instruction and data memories. | Datapath design, Combinational control |
| [CA2 · Multicycle RISC-V core](CA2/) | Schedule instruction fetch and data access through one memory and reuse the ALU across states. | Finite-state control, Hardware reuse |
| [CA3 · Five-stage RISC-V pipeline](CA3/) | Handle data dependencies with forwarding and stalls, then flush instructions on a redirect. | Pipelining, Hazard detection |

## Where to start

Follow a load and its dependent comparison through the [single-cycle datapath](CA1/rtl/datapath.v), [multicycle controller](CA2/rtl/mainController.sv) and [pipeline hazard unit](CA3/rtl/HazardUnit.v).

## Running the examples

Icarus Verilog may warn about short initialization files because the examples populate only part of each memory. All three simulations produced `-20 -12 -5 -1 0 7 18 33 50 85`. For a software reference, compile `program/sort.c` in any project. The testbenches run for fixed intervals, so their stop times are unsuitable for comparing instruction throughput.
