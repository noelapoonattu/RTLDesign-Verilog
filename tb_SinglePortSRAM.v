`timescale 1ns/1ns
module tb_sram1port();

reg clk, rst, en, wr; 
reg [5:0] addr;
reg [7:0] indata;
wire [7:0] outdata;

always #2 clk = ~clk;

sram1port ram( clk, rst, en, wr, addr, indata, outdata);

initial
begin
	clk = 1'b0; rst = 1;

	#10;
	rst = 0;

	#2;
	en = 1; wr = 1; //write
	indata = 8'h1; addr = 6'd0;

	#5;
	en = 1; wr = 1; //write
	indata = 8'h4; addr = 6'd1;

	#5;
	en = 1; wr = 1; //write
	indata = 8'h2; addr = 6'd2;

	#5;
	en = 1; wr = 0; //read
	addr = 6'd2;

	#5;
	en = 1; wr = 0; //read
	addr = 6'd3;

	#5;
	en = 1; wr = 0; //read
	addr = 6'd0;

	#5;
	en = 1; wr = 0; //read
	addr = 6'd1;

	#5;
	en = 0; wr = 0; //unknown
	addr = 6'd1;
	
	#5;
	en = 0; wr = 0; //unknown
	addr = 6'd1;
end

initial 
begin
$monitor("Time = %t, clk %b, rst %b, en %b, wr %b, addr %d, indata %h, outdata %h", $time, clk, rst, en, wr, addr, indata, outdata);
#100 $stop;
end
endmodule
	

