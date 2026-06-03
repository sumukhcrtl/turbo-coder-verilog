`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   18:17:42 11/22/2022
// Design Name:   interleaver_rsc
// Module Name:   Z:/turbo encoder and decoder/turbo/interleaver_rsc_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: interleaver_rsc
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module interleaver_rsc_test;

	// Inputs
	reg inter_in;
	reg clk;
	reg rst;

	// Outputs
	wire out;

	// Instantiate the Unit Under Test (UUT)
	interleaver_rsc uut (
		.inter_in(inter_in), 
		.clk(clk), 
		.rst(rst), 
		.out(out)
	);

	initial begin
		// Initialize Inputs
		inter_in = 0;
		clk = 0;
		rst = 0;

		#10
		inter_in=0;
		
		#10
		inter_in=1;
		
		#10
		inter_in=1;
		
		#10
		inter_in=0;
		
		#10
		inter_in=1;
		
		#10
		inter_in=1;
		
		#10
		inter_in=0;
		
		#20
		$finish;

	end
   always
   #5 clk=~clk;   
endmodule

