`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:55:59 11/22/2022 
// Design Name: 
// Module Name:    interleaver_rsc 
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
module interleaver_rsc(inter_in,clk,rst,out);

input inter_in,rst;
input clk;
wire inter_out;
output out;
interleaver i1(inter_in,inter_out,clk);
rsc i2(inter_out,clk,out,rst);

endmodule
