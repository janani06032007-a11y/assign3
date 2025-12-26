module tb_half_subtractor;
reg a,b;
wire diff,borrow;
//Instantiate Half Subtractor
tb_half_subtractor dut(.a(a),.b(b),.diff(diff),.borrow(borrow));
initial begin
a=0;b=0;
#2 a=0;b=1;
#2 a=1;b=0;
#2 a=1;b=1;
end
always @(a or b)
$display("time=%0t INPUT VALUES: a=%b b=%b OUTPUT VALUES:diff=%b,borrow=%b",$time,a,b,diff,borrow);
endmodule
