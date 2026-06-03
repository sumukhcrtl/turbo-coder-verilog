`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:35:09 11/23/2022 
// Design Name: 
// Module Name:    in_out 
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
module in_out(in,out,clk );

input in;
input clk;

output reg [7:0] out;

reg [3:0] counter=4'd0;


always@(posedge clk) begin

if(counter<=4'd7) begin
out[counter]<=in;
counter<=counter+1;
end
else if(counter>4'd7) begin
out<=out;
counter<=counter;
end

end

endmodule
