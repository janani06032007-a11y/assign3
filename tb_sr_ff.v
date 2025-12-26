`timescale 1ns/1ps
module tb_sr_ff;
  reg s, r, clk, rst;
  wire q;
  // Instantiate the SR flip-flop
  sr_ff dut (.s(s),.r(r),.clk(clk),.rst(rst),.q(q));

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    // Initial values
    clk = 0;rst = 1'b1;s   = 1'b0;r   = 1'b0;

    #10 rst = 1'b0;    
    #10 s = 1'b1; r = 1'b0;
    #10 s = 1'b0; r = 1'b0;
    #10 s = 1'b0; r = 1'b1;
    #10 s = 1'b0; r = 1'b0;
    #10 s = 1'b1; r = 1'b1;
    #20 $finish;
  end
endmodule
