`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   16:56:36 11/22/2022
// Design Name:   rsc_out
// Module Name:   Z:/turbo encoder and decoder/turbo/rsc_out_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: rsc_out
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module rsc_out_test;

	// Inputs
	reg clk;
	reg in;
	reg rst;

	// Outputs
	wire [7:0] r_out;
	wire [7:0] parity_bits;

	// Instantiate the Unit Under Test (UUT)
	rsc_out uut (
		.clk(clk), 
		.in(in), 
		.r_out(r_out), 
		.rst(rst),.parity_bits(parity_bits)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		in = 0;
		rst = 0;
		#10
		in=0;
		#10
		in=0;
		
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

