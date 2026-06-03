`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:40:19 11/22/2022
// Design Name:   rsc
// Module Name:   Z:/turbo encoder and decoder/turbo/rsc_test_bench.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: rsc
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module rsc_test_bench;

	// Inputs
	reg in;
	reg clk;
	reg rst;

	// Outputs
	wire out;
	wire[7:0] parity_bits;

	// Instantiate the Unit Under Test (UUT)
	rsc uut (
		.in(in), 
		.clk(clk), 
		.out(out), 
		.rst(rst),.parity_bits(parity_bits)
	);

	initial begin
		// Initialize Inputs
		
		clk = 0;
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
		
	
		
		
		#500
		$finish;

	end
      always
		#5 clk=~clk;
endmodule

