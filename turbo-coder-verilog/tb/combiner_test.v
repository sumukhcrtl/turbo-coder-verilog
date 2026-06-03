`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:59:49 11/23/2022
// Design Name:   combiner
// Module Name:   Z:/turbo encoder and decoder/code/turbo/combiner_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: combiner
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module combiner_test;

	// Inputs
	reg in;
	reg clk;
	reg rst;

	// Outputs
	wire [23:0] out;

	// Instantiate the Unit Under Test (UUT)
	combiner uut (
		.in(in), 
		.out(out), 
		.clk(clk), 
		.rst(rst)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		clk = 0;
		rst = 0;
      
		#10
		in=1;
		
		#10
		in=0;
		
		#10
		in=0;
		
		#10
		in=1;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#300
		$finish;
		
		
		
	end
    always
    #5 clk=~clk;	 
endmodule

