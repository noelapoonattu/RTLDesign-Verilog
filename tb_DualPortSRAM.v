module tb_DualRam;

parameter AddrWidth = 5, AddrSize = 6;

reg clk =0, rst, en, wrA, wrB;
reg [AddrSize - 1: 0] AddrA, AddrB;
reg [AddrWidth - 1: 0] DinA, DinB;
wire [AddrWidth - 1: 0] DoutA, DoutB;

dualsram #(AddrSize , AddrWidth ) dut (.*);

 
always #2.5 clk = ~clk;

    initial begin
        $display("Starting simulation...");
        $monitor("Time=%0t | clk=%b rst=%b en=%b || wrA=%b wrB=%b || dinA=%d dinB=%d  || AddrA=%d dataA=%d AddrB=%d dataB=%d || DoutA=%d, DoutB=%d ", $time, clk, rst, en, wrA, wrB, DinA, DinB, AddrA, dut.dataA, AddrB, dut.dataB, DoutA, DoutB);

        // Reset
        #10 rst = 1; AddrA = 12; 
	#5 rst = 0; en = 1; wrA = 0; AddrA = 12; //ReadA
	#5 en = 1; wrB = 0; AddrB = 12; //ReadB

	//Checking
	#7.5 rst = 1; AddrB = 17; 
	#5 rst = 0; en = 1; wrB = 0; AddrB = 17; //ReadB
	#5 en = 1; wrA = 0; AddrA = 17; //ReadA


        // Write to addressA 9
        #10 en = 1; wrA = 1; AddrA = 9; DinA = 100;

	// Write to addressB 9
        #10 en = 1; wrB = 1; AddrB = 9; DinB = 99;
	
	#5 rst = 0; en = 1; wrB = 0; AddrB = 9; //ReadB
	#5 rst = 0; en = 1; wrA = 0; AddrA = 9; //ReadA


        #20 $stop;
    end

endmodule
