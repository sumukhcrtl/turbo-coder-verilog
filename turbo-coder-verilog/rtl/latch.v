`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:21:31 09/14/2022 
// Design Name: 
// Module Name:    latch 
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
module latch( din,clk,clk_out
    );
		input clk,din;
		output  reg clk_out;
		
		always@(posedge clk)
		begin
		if(din==1)
		clk_out<=1;
		else
		clk_out<=0;
		end

endmodule

