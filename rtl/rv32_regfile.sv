module rv32_regfile (
  input logic clk, we,
  input logic [4:0] rs1, rs2, rd,
  input logic [31:0] wd,
  output logic [31:0] rv1, rv2
);
  logic [31:0] regs [0:31];
  integer i;
  initial for (i=0;i<32;i=i+1) regs[i]=0;
  assign rv1 = (rs1 == 0) ? 32'b0 : regs[rs1];
  assign rv2 = (rs2 == 0) ? 32'b0 : regs[rs2];
  always_ff @(posedge clk)
    if (we && rd != 0) regs[rd] <= wd;
endmodule
