module tb_rca_4;
reg [3:0]A,B;
reg Cin;
wire [3:0] Sum;
wire Cout;

rca_4 dut(.A(A),.B(B),.Cin(Cin),.Sum(Sum),.Cout(Cout));

initial begin
A=4'b0000; B=4'b0000; Cin=1'b0; #10;
$display("A=%d; B=%d; Cin=%b; Sum=%d; Cout=%b",A,B,Cin,Sum,Cout);
A=4'b0001; B=4'b0010; Cin=1'b0; #10;
$display("A=%d; B=%d; Cin=%b; Sum=%d; Cout=%b",A,B,Cin,Sum,Cout);
A=4'b0010; B=4'b0011; Cin=1'b0; #10;
$display("A=%d; B=%d; Cin=%b; Sum=%d; Cout=%b",A,B,Cin,Sum,Cout);
A=4'b0011; B=4'b1000; Cin=1'b0; #10;
$display("A=%d; B=%d; Cin=%b; Sum=%d; Cout=%b",A,B,Cin,Sum,Cout);
A=4'b1000; B=4'b1100; Cin=1'b0; #10;
$display("A=%d; B=%d; Cin=%b; Sum=%d; Cout=%b",A,B,Cin,Sum,Cout);
end 
endmodule
