`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   11:20:27 11/23/2022
// Design Name:   interleaver_out
// Module Name:   Z:/turbo encoder and decoder/code/turbo/interleaver_out_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: interleaver_out
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module interleaver_out_test;

	// Inputs
	reg inter_in;
	reg clk;

	// Outputs
	wire out;

	// Instantiate the Unit Under Test (UUT)
	interleaver_out uut (
		.inter_in(inter_in), 
		.out(out), 
		.clk(clk)
	);

	initial begin
		// Initialize Inputs
		inter_in = 0;
		clk = 0;

		

		#10
		inter_in=0;
		
		#10
		inter_in=1;
		
		#10
		inter_in=0;
		
		#10
		inter_in=0;
		
		#10
		inter_in=1;
		
		#10
		inter_in=1;
		
		#10
		inter_in=0;
		
		#350
		$finish;

	end
      always
		#5 clk=~clk;
      
endmodule

