# PicoRV32-Style Compact RISC-V Core — Customization Project

An educational SystemVerilog project for exploring a compact 32-bit RISC-V-inspired CPU datapath and extending it for FPGA/ASIC learning.

> **Important:** This is an original teaching implementation of a small RV32I instruction subset. It is **not** the official PicoRV32 project, is not binary-compatible with every RV32I program, and is not production-ready silicon IP.

## Included
- SystemVerilog ALU and integer register file
- Compact instruction decode and execution core
- Small instruction/data memories with a sample program
- LW/SW word memory operations
- EBREAK simulation halt
- Self-checking testbench and VCD dump generation
- Expected simulation marker and illustrative execution timeline
- Architecture, verification, and customization documentation
- Icarus Verilog and Verilator helper scripts

## Requirements
- Icarus Verilog 11+ (or a compatible SystemVerilog simulator)
- GTKWave (optional, for VCD viewing)
- Verilator (optional, for linting)

## Run simulation
From the project root:

```bash
iverilog -g2012 -o simv rtl/rv32_pkg.sv rtl/rv32_alu.sv rtl/rv32_regfile.sv rtl/picorv32_custom.sv tb/tb_picorv32_custom.sv
vvp simv
gtkwave picorv32_custom.vcd
```

Expected successful test marker:

```text
PASS: x10=12; store/load path verified
```

## GitHub upload
Upload the complete folder to a public repository. Keep the limitations statement in the README so the project is accurately described. Suggested repository name: `picorv32-style-riscv-core`.

## Suggested next steps
Implement branches, shifts, byte/halfword loads and stores, CSRs, interrupts, and a valid/ready memory interface. Add formal assertions and run synthesis before making ASIC/FPGA performance claims.
