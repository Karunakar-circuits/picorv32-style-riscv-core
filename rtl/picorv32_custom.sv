// Educational compact RV32I-subset core; not the upstream PicoRV32 implementation.
module picorv32_custom #(
  parameter integer IMEM_WORDS = 64,
  parameter integer DMEM_WORDS = 64
)(
  input logic clk, reset,
  output logic halted,
  output logic [31:0] pc,
  output logic [31:0] debug_x10
);
  logic [31:0] imem [0:IMEM_WORDS-1];
  logic [31:0] dmem [0:DMEM_WORDS-1];
  logic [31:0] instr, rs1v, rs2v, imm, alu_y, wb_data;
  logic [4:0] rs1, rs2, rd;
  logic reg_we, mem_we, mem_re, branch, take_branch;
  logic [2:0] funct3;
  logic [6:0] opcode, funct7;
  logic [31:0] next_pc;
  rv32_pkg::alu_op_t alu_op;
  logic zero;
  integer k;

  initial begin
    for (k=0;k<IMEM_WORDS;k=k+1) imem[k]=32'h00000013; // NOP
    for (k=0;k<DMEM_WORDS;k=k+1) dmem[k]=0;
    // Program: x1=7; x2=5; x3=x1+x2; store x3 at dmem[0]; load x10.
    imem[0]=32'h00700093; // addi x1,x0,7
    imem[1]=32'h00500113; // addi x2,x0,5
    imem[2]=32'h002081b3; // add x3,x1,x2
    imem[3]=32'h00302023; // sw x3,0(x0)
    imem[4]=32'h00002503; // lw x10,0(x0)
    imem[5]=32'h00100073; // ebreak (halt)
  end

  assign instr = imem[pc[31:2]];
  assign opcode=instr[6:0];
  assign rd=instr[11:7];
  assign funct3=instr[14:12];
  assign rs1=instr[19:15];
  assign rs2=instr[24:20];
  assign funct7=instr[31:25];
  rv32_regfile rf(.clk(clk),.we(reg_we),.rs1(rs1),.rs2(rs2),.rd(rd),.wd(wb_data),.rv1(rs1v),.rv2(rs2v));

  always_comb begin
    imm=32'b0; alu_op=rv32_pkg::ALU_ADD;
    reg_we=1'b0; mem_we=1'b0; mem_re=1'b0; branch=1'b0;
    wb_data=alu_y;
    case(opcode)
      7'h13: begin // ADDI and basic immediate ALU
        imm={{20{instr[31]}},instr[31:20]}; reg_we=1;
        case(funct3)
          3'b000: alu_op=rv32_pkg::ALU_ADD;
          3'b111: alu_op=rv32_pkg::ALU_AND;
          3'b110: alu_op=rv32_pkg::ALU_OR;
          3'b100: alu_op=rv32_pkg::ALU_XOR;
          3'b010: alu_op=rv32_pkg::ALU_SLT;
          default: alu_op=rv32_pkg::ALU_ADD;
        endcase
      end
      7'h33: begin // register-register arithmetic subset
        reg_we=1;
        case(funct3)
          3'b000: alu_op=funct7[5] ? rv32_pkg::ALU_SUB : rv32_pkg::ALU_ADD;
          3'b111: alu_op=rv32_pkg::ALU_AND;
          3'b110: alu_op=rv32_pkg::ALU_OR;
          3'b100: alu_op=rv32_pkg::ALU_XOR;
          3'b010: alu_op=rv32_pkg::ALU_SLT;
          default: alu_op=rv32_pkg::ALU_ADD;
        endcase
      end
      7'h03: begin imm={{20{instr[31]}},instr[31:20]}; mem_re=1; reg_we=1; end
      7'h23: begin imm={{20{instr[31]}},instr[31:25],instr[11:7]}; mem_we=1; end
      7'h73: begin reg_we=0; end
      default: begin end
    endcase
    if (opcode==7'h33) wb_data=alu_y;
    if (opcode==7'h13) wb_data=alu_y;
    if (mem_re) wb_data=dmem[(rs1v+imm)>>2];
  end

  rv32_alu alu(.a(rs1v),.b((opcode==7'h13 || opcode==7'h03 || opcode==7'h23)?imm:rs2v),.op(alu_op),.y(alu_y),.zero(zero));

  always_ff @(posedge clk) begin
    if(reset) begin pc<=0; halted<=0; end
    else if(!halted) begin
      if(mem_we) dmem[(rs1v+imm)>>2] <= rs2v;
      if(opcode==7'h73) halted<=1;
      else pc<=pc+4;
    end
  end
  assign debug_x10=rf.regs[10];
endmodule
