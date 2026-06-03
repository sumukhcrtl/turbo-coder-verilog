`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:56:49 09/14/2022 
// Design Name: 
// Module Name:    rlatch 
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
module rlatch( din,clk,clk_out
    );
		input clk,din;
		output  reg clk_out;
		
		always@(negedge clk)
		begin
		if(din==1)
		clk_out<=1;
		else
		clk_out<=0;
		end

endmodule
