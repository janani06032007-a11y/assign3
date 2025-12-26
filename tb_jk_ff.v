`timescale 1ns/1ps
module tb_jk_ff;
  reg j, k, clk, rst;
  wire q;
  // Instantiate the JK flip-flop
  jk_ff dut (.j(j),.k(k),.clk(clk),.rst(rst),.q(q));
  // Clock generation
  always #5 clk = ~clk;
  initial begin
    // Initial values
    clk = 0;rst = 1'b1;j   = 1'b0;k   = 1'b0;
    #10 rst = 1'b0;  
    #10 j = 1'b0; k = 1'b0;
    #10 j = 1'b0; k = 1'b1;
    #10 j = 1'b1; k = 1'b0;
    #10 j = 1'b1; k = 1'b1;
    #10 j = 1'b1; k = 1'b1;
    #20 $finish;
  end
endmodule
