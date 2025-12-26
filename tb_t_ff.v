`timescale 1ns/1ps
module tb_t_ff;
  reg t, clk, rst;
  wire q;
  // Instantiate the T flip-flop
  t_ff dut (.t(t),.clk(clk),.rst(rst),.q(q));
  // Clock generation
  always #5 clk = ~clk;
  initial begin
    // Initial values
    clk = 0;rst = 1'b1;t   = 1'b0;

    #10 rst = 1'b0;     
    #10 t = 1'b0;
    #10 t = 1'b1;
    #10 t = 1'b1;
    #10 t = 1'b0;
    #10 t = 1'b1;
    #20 $finish;
  end

endmodule
