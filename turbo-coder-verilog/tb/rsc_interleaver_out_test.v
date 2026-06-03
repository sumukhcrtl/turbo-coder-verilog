`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:13:35 11/23/2022
// Design Name:   rsc_interleaver_out
// Module Name:   Z:/turbo encoder and decoder/code/turbo/rsc_interleaver_out_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: rsc_interleaver_out
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module rsc_interleaver_out_test;

	// Inputs
	reg clk;
	reg inter_in;
	reg rst;

	// Outputs
	wire [7:0] r_in_out;

	// Instantiate the Unit Under Test (UUT)
	rsc_interleaver_out uut (
		.clk(clk), 
		.inter_in(inter_in), 
		.r_in_out(r_in_out), 
		.rst(rst)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		inter_in = 1;
		rst = 0;
		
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
		
		
		
		
		
		#300
		$finish;
		

	end
     always
     #5 clk=~clk;	  
      
endmodule

