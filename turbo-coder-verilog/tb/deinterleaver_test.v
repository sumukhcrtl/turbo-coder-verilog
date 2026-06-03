`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   15:33:30 12/12/2022
// Design Name:   deinterleaver
// Module Name:   Z:/turbo encoder and decoder/code/turbo/deinterleaver_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: deinterleaver
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module deinterleaver_test;

	// Inputs
	reg [7:0] in;
	

	// Outputs
	wire [7:0] out;

	// Instantiate the Unit Under Test (UUT)
	deinterleaver uut (
		.in(in), 
		.out(out)
	
	);

	initial begin
		// Initialize Inputs
		
		
		#10
		in=8'b10101010;
		
		#50
		$finish;

	end
    
endmodule

