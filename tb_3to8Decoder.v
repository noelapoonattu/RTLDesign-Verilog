module tb_decoder_3to8;

reg [2:0] a;
reg en;
wire [7:0] y;
integer i;

decoder_3to8 dec(a, en, y);


initial
begin
a = 3'b0;
en = 1'b0; a = 2;
#2 en = 1'b1;
for (i=0; i<2**3;i = i+1)
	//#2 a = i;
	#2 a = $urandom();

#20 $stop;
end
initial
$monitor("en %d, a %b, y %b", en, a, y);
endmodule
