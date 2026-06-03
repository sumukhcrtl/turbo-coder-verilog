`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:17:34 12/13/2022
// Design Name:   turbo_encoder
// Module Name:   Z:/turbo encoder and decoder/code/turbo/turbo_encoder_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: turbo_encoder
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module turbo_encoder_test;

	// Inputs
	reg in;
	reg clk;
	reg rst;

	// Outputs
	wire [23:0] out;
	wire [7:0] parity_bits_interleaver;
	wire [7:0] parity_bits_rsc;
	wire rsc_out;
	wire rsc_interleaver_out;

	// Instantiate the Unit Under Test (UUT)
	turbo_encoder uut (
		.in(in), 
		.out(out), 
		.clk(clk), 
		.rst(rst),.parity_bits_interleaver(parity_bits_interleaver),.parity_bits_rsc(parity_bits_rsc),.rsc_out(rsc_out),.rsc_interleaver_out(rsc_interleaver_out)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		in = 1;
		rst = 0;
		
		#10
		in=1;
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
		
		
		
		
		
		#300
		$finish;
		

	end
     always
     #5 clk=~clk;	    
endmodule

