`timescale 1ns/1ps
module tb_picorv32_custom;
  logic clk=0, reset=1;
  logic halted;
  logic [31:0] pc, debug_x10;
  always #5 clk=~clk;
  picorv32_custom dut(.clk(clk),.reset(reset),.halted(halted),.pc(pc),.debug_x10(debug_x10));
  initial begin
    $dumpfile("picorv32_custom.vcd");
    $dumpvars(0,tb_picorv32_custom);
    repeat(2) @(posedge clk);
    reset<=0;
    wait(halted);
    #1;
    if(debug_x10 !== 32'd12) $fatal(1,"FAIL: x10 expected 12, got %0d",debug_x10);
    $display("PASS: x10=%0d; store/load path verified",debug_x10);
    $finish;
  end
  initial begin #500; $fatal(1,"TIMEOUT"); end
endmodule
