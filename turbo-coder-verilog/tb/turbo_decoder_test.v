`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:56:22 12/16/2022
// Design Name:   turbo_decoder
// Module Name:   Z:/turbo encoder and decoder/code/turbo/turbo_decoder_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: turbo_decoder
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module turbo_decoder_test;

	// Inputs
	reg in;
	reg rst;
	reg clk;

	// Outputs
	wire siso_decoder_out_1;
	wire siso_decoder_out_2;
	wire [7:0] siso_deinterleaver_out;
	wire [7:0] siso_out;
	wire turbo_decoder_out;

	// Instantiate the Unit Under Test (UUT)
	turbo_decoder uut (
		.in(in), 
		.rst(rst), 
		.clk(clk), 
		.siso_decoder_out_1(siso_decoder_out_1), 
		.siso_decoder_out_2(siso_decoder_out_2), 
		.siso_deinterleaver_out(siso_deinterleaver_out),.siso_out(siso_out),.turbo_decoder_out(turbo_decoder_out)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		rst = 0;
		clk = 0;
  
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
		
		 #10
		in=1;
		
		 #10
		in=1;
		
		 #10
		in=0;
		
		#250
		$finish;
		
		
		
		
		

	end
      always #5 clk=~clk;
endmodule

