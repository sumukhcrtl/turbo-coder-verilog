`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   15:25:59 12/12/2022
// Design Name:   int_de
// Module Name:   Z:/turbo encoder and decoder/code/turbo/int_de_test.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: int_de
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module int_de_test;

	// Inputs
	reg in;
	reg clk;

	// Outputs
	wire [7:0] out;

	// Instantiate the Unit Under Test (UUT)
	int_de uut (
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
		in=0;
		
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
		
		#200
		$finish;

	end
      always
		#5 clk=~clk;
      
endmodule

