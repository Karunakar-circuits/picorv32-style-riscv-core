#!/usr/bin/env bash
set -euo pipefail
verilator --lint-only --timing -Wall rtl/rv32_pkg.sv rtl/rv32_alu.sv rtl/rv32_regfile.sv rtl/picorv32_custom.sv tb/tb_picorv32_custom.sv
