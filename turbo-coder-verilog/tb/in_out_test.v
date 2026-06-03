`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:41:20 11/23/2022
// Design Name:   in_out
// Module Name:   Z:/turbo encoder and decoder/code/turbo/in_out_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: in_out
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module in_out_test;

	// Inputs
	reg in;
	reg clk;

	// Outputs
	wire [7:0] out;

	// Instantiate the Unit Under Test (UUT)
	in_out uut (
		.in(in), 
		.out(out), 
		.clk(clk)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		clk = 0;
 
		#10
		in=0;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#10
		in=1;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#10
		in=1;
		
		
		#200
		$finish;
	end
      always
		#5 clk=~clk;
endmodule

