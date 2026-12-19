# Architecture overview

This learning project is a compact, single-cycle-per-instruction RV32I-subset teaching core. It includes a 32-bit program counter, instruction memory, 32 x 32-bit integer register file (x0 hardwired to zero on reads), ALU, small data memory, and a simple decode/control path.

## Supported instruction subset
- ADDI
- ADD, SUB, AND, OR, XOR, SLT (register-register)
- LW and SW (word access, aligned addresses)
- EBREAK as a simulation halt

## Deliberate scope
This is not the official PicoRV32 RTL and is not a complete RV32I implementation. It does not include the PicoRV32 valid/ready memory interface, compressed instructions, interrupts, CSRs, exceptions, privilege modes, byte/halfword accesses, or a pipelined microarchitecture. It is intended as a compact base for analysis and customization, not drop-in silicon IP.
