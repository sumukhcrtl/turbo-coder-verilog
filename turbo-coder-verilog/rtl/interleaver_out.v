`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:03:01 11/23/2022 
// Design Name: 
// Module Name:    interleaver_out 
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
module interleaver_out(inter_in,out,clk );

input inter_in;
output out;
wire [7:0] inter_out;
input clk;

interleaver i1(inter_in,inter_out,clk);
interleaver_paralell i2(inter_out,out,clk);

endmodule
