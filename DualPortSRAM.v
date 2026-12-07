module dualsram #(parameter AddrSize = 8, AddrWidth = 5)
(
input clk, rst, en, wrA, wrB,
input [AddrSize - 1: 0] AddrA, AddrB,
input [AddrWidth - 1: 0] DinA, DinB,
output [AddrWidth - 1: 0] DoutA, DoutB);

reg [AddrWidth - 1: 0] dataA, dataB;
reg [AddrWidth - 1: 0] mem [2**AddrSize -1:0];

assign DoutA = ( en&& ! wrA) ? dataA: 'z;
assign DoutB = ( en&& ! wrB) ? dataB: 'z;

always @(posedge clk)

 case({rst, en, wrA, wrB})
	4'b1xxx:
		begin
			dataA <= 0; dataB <= 0;
		end
	4'b0111:
		begin
			if (AddrA == AddrB)
				mem[AddrA] <= DinA;
			else
				mem[AddrA] <= DinA; mem[AddrB] <= DinB;
		end
	4'b0110:
		begin
			mem[AddrA] <= DinA; dataB <= mem[AddrB] ;
		end
	4'b0101:
		begin
			mem[AddrB] <= DinB; dataA <= mem[AddrA] ;
		end
	4'b0100:
		begin
			dataB <= mem[AddrB]; dataA <= mem[AddrA] ;
		end
	default:
		begin
			dataB <= 'z; dataA <= 'z ;
		end
 endcase

endmodule

