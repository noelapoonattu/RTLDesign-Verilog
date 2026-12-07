module tb_FIFO();

reg clk, rst, wr_en, rd_en;
reg [3:0] buf_in;
wire Full, Empty;
wire [3:0] Counter;
wire [3:0] buf_out;
integer i;

FIFO fi(clk, rst, wr_en, rd_en, buf_in, Full, Empty, Counter, buf_out);

always #5 clk = ~clk;

initial 
begin
	clk = 0; rst =0; wr_en =0; rd_en = 0; buf_in =0;
	$monitor("clk %b, rst %b, wr_en %b, rd_en %b buf_in %d, Full %b, Empty %b, Counter %d, buf_out %d",clk, rst, wr_en, rd_en, buf_in, Full, Empty, Counter, buf_out);
end

initial 
begin
	#1; rst = 1;
	#14; rst = 0;
	
	wr_en = 1;
	for (i =0; i<16; i = i+2)
	begin 
		buf_in = i;
		#10 ;
	end
	
	#5; rd_en = 1;
	#10; wr_en =0;

	#60; rd_en = 0;
	
#200; $stop	;
	
end
endmodule

