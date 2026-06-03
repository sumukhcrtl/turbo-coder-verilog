`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:33:21 12/15/2022
// Design Name:   temporary_connector
// Module Name:   Z:/turbo encoder and decoder/code/turbo/temporary_connecter_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: temporary_connector
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module temporary_connecter_test;

	// Inputs
	reg in;
	reg rst;
	reg clk;

	// Outputs
	wire decoder_out;
	wire [7:0] deinterleaver_out;

	// Instantiate the Unit Under Test (UUT)
	temporary_connector uut (
		.in(in), 
		.rst(rst), 
		.clk(clk), 
		.decoder_out(decoder_out), .deinterleaver_out(deinterleaver_out)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		rst = 0;
		clk = 0;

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
		in=0;
		
		#10
		in=1;
		
		#10
		in=0;
		
		#400
		$finish;

	end
      always
		#5 clk=~clk;
endmodule

