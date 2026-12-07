module HalfAdder( A, B, Sum, Carry);
input A, B;
output wire Sum, Carry;
assign Sum = A^B;
assign Carry = A&B;
endmodule
