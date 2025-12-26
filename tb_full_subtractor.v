module tb_full_subtractor;

  reg a, b, bin;
  wire diff, borrow;

  // Instantiate Full Subtractor
  full_subtractor dut (
    .a(a),
    .b(b),
    .bin(bin),
    .diff(diff),
    .borrow(borrow)
  );

  initial begin
    a = 0; b = 0; bin = 0;
    #2 a = 0; b = 0; bin = 1;
    #2 a = 0; b = 1; bin = 0;
    #2 a = 0; b = 1; bin = 1;
    #2 a = 1; b = 0; bin = 0;
    #2 a = 1; b = 0; bin = 1;
    #2 a = 1; b = 1; bin = 0;
    #2 a = 1; b = 1; bin = 1;
    #10 $finish;
  end

  always @(a or b or bin)
    $display("time=%0t INPUT VALUES: a=%b b=%b bin=%b OUTPUT VALUES: diff=%b borrow=%b",
              $time, a, b, bin, diff, borrow);

endmodule
