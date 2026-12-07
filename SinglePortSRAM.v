module sram1port(
	input clk, rst, en, wr, 
	input [5:0] addr, 
	input [7:0] indata,
	output wire [7:0] outdata);

reg [7:0] mem [63:0]; // 64 Locations/Addresses. 6 Address Size. 64x8=512 bits Memory Size

reg [7:0] data;
assign outdata = ( en && !wr) ? data: 'z;


always @(posedge clk) 
	case( {rst, en, wr} )
		3'b1xx:	data <= 0;
		3'b011:	mem[addr] <= indata;
		3'b010: data <= mem[addr];
		//3'b00x: data <= 'z;
		default:data <= 'z;
	endcase
endmodule
	
