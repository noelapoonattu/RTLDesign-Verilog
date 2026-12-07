`timescale 1ns/1ns
module HA_tb;
reg A,B;
wire Sum, Carry;

HalfAdder h1(.A(A), .B(B), .Sum(Sum), .Carry(Carry));

initial
begin
A = 1'b0; B = 1'b0;
#3 A = 1'b0; B = 1'b1;
#3 A = 1'b1; B = 1'b0;
#3 A = 1'b1; B = 1'b1;
#3;
end
initial
$monitor("A %d, B %d, Sum %d, Carry %d", A, B, Sum, Carry);
endmodule
