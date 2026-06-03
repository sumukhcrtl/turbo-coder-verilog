`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   11:54:32 11/18/2022
// Design Name:   fifo
// Module Name:   Z:/turbo encoder and decoder/turbo/fifo_test1.v
// Project Name:  turbo
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: fifo
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module fifo_test1;

	// Inputs
	reg in;
	reg write_en;
	reg read_en;
	reg clk;
	reg rst;

	// Outputs
	wire [7:0]out;
	wire full;
	wire nill;

	// Instantiate the Unit Under Test (UUT)
	fifo uut (
		.in(in), 
		.out(out), 
		.write_en(write_en), 
		.read_en(read_en), 
		.clk(clk), 
		.rst(rst), 
		.full(full), 
		.nill(nill)
	);

	initial begin
		// Initialize Inputs
		in = 0;
		write_en = 0;
		read_en = 0;
		clk = 0;
		rst = 0;

		// Wait 100 ns for global reset to finish
		#10
		in=1'b1;
		write_en = 1;
		read_en = 0;
		
			#10
		in=1'b1;
		write_en = 1;
		read_en = 0;
		
			#10
		in=1'b0;
		write_en = 1;
		read_en = 0;
		
			#10
		in=1'b1;
		write_en = 1;
		read_en = 0;
		
		#10
		in=1'b0;
		#10
		in=1'b1;
		#10
		in=1'b1;
		#10
		in=1'b0;
		
		#10
		write_en = 0;
		read_en = 1;
		
      #150
		$finish;
	end
      always
		#5 clk=~clk;
endmodule

