`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:27:10 09/15/2022 
// Design Name: 
// Module Name:    agffclk 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module agffclk(din,clk,clk_out
    );

		input din,clk;
		output clk_out;
		
		
		wire q1,clk_g,xor_out;
		
		rlatch l1(din,clk,q1);
		latch l2(q1,clk_g,clk_out);
		nwxor l3(q1,clk_out,xor_out);
		and l4(clk_g,clk,xor_out);
		
		
				
		
		

		
endmodule
