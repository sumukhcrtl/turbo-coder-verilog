`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   18:43:03 11/22/2022
// Design Name:   interleaver
// Module Name:   Z:/turbo encoder and decoder/turbo/interleaver_r_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: interleaver
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module interleaver_r_test;

	// Inputs
	reg in;
	reg clk;

	// Outputs
	wire [7:0] out;

	// Instantiate the Unit Under Test (UUT)
	interleaver uut (
		.in(in), 
		.out(out), 
		.clk(clk)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		clk = 0;

		#10
		in=1;
		
		#10
		in=1;
		
		#10
		in=1;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#200
		$finish;

	end
      always
		#5 clk=~clk;
endmodule

