module FIFO ( 
input wire clk, rst, wr_en, rd_en,
input wire [3:0] buf_in,
output wire Full, Empty, 
output reg [3:0] Counter,
output reg [3:0] buf_out);

reg [3:0] buf_mem[7:0];
reg [2:0] wr_ptr, rd_ptr;

assign Full = (Counter == 8);
assign Empty = (Counter == 0);

always @(posedge clk or posedge rst)
	if(rst)
		Counter <= 0;
	else
		case({wr_en && !Full, rd_en && !Empty})
			2'b10: Counter <= Counter + 1;
			2'b01: Counter <= Counter - 1;

			default: Counter <= Counter;
		endcase


always @(posedge clk or posedge rst)
	if(rst)
	begin
		wr_ptr <= 0;
		rd_ptr <= 0;
	end
	else
		case({wr_en && !Full, rd_en && !Empty})
			2'b10: wr_ptr <= wr_ptr + 1;
			2'b01: rd_ptr <= rd_ptr + 1;
			2'b11: begin
				wr_ptr <= wr_ptr + 1;
				rd_ptr <= rd_ptr + 1;
			       end

			default: begin
				wr_ptr <= wr_ptr;
				rd_ptr <= rd_ptr;
			       end
		endcase




always @(posedge clk or posedge rst)
	if(rst)
		buf_out <= 0;

	else
		case({wr_en && !Full, rd_en && !Empty})
			2'b10: buf_mem[wr_ptr] <= buf_in;
			2'b01: buf_out <= buf_mem[rd_ptr];
			2'b11: begin
				buf_mem[wr_ptr] <= buf_in;
				buf_out <= buf_mem[rd_ptr];
			       end

			default: begin
				buf_out <= buf_out;
				buf_mem[wr_ptr] <= buf_mem[wr_ptr];
			       end
		endcase
	


endmodule
