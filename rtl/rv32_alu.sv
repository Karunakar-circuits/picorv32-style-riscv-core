module rv32_alu (
  input logic [31:0] a, b,
  input rv32_pkg::alu_op_t op,
  output logic [31:0] y,
  output logic zero
);
  always_comb begin
    case (op)
      rv32_pkg::ALU_ADD: y = a + b;
      rv32_pkg::ALU_SUB: y = a - b;
      rv32_pkg::ALU_AND: y = a & b;
      rv32_pkg::ALU_OR : y = a | b;
      rv32_pkg::ALU_XOR: y = a ^ b;
      rv32_pkg::ALU_SLT: y = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
      rv32_pkg::ALU_SLL: y = a << b[4:0];
      rv32_pkg::ALU_SRL: y = a >> b[4:0];
      default: y = 32'b0;
    endcase
  end
  assign zero = (y == 0);
endmodule
