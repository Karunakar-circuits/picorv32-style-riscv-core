# Customization exercises

1. **Parameterize memory depth:** change `IMEM_WORDS` and `DMEM_WORDS`; add bounds checking for addresses.
2. **Add instructions:** implement SLLI/SRLI and BEQ with explicit immediate generation and PC selection.
3. **Add memory handshake:** replace internal data memory with a ready/valid bus interface.
4. **Add pipeline stages:** separate fetch, decode, execute, memory, and writeback; then implement forwarding and load-use stalls.
5. **ASIC/FPGA evaluation:** synthesize with a selected toolchain, inspect inferred memories, timing, area, and critical paths. No PPA numbers are supplied because none were measured.
6. **Verification:** add directed tests, randomized instruction streams, assertions, and a reference-model comparison.
