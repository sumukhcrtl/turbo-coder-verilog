`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:49:51 11/16/2022 
// Design Name: 
// Module Name:    fifo 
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
module fifo(in,out,write_en,read_en,clk,rst,full,nill);

input in;
output reg [7:0]out;
output reg full,nill;
input rst;
input write_en,read_en;
input clk;
reg  fifo[7:0];
reg [3:0]w_counter=3'b0;
reg [3:0]r_counter=3'b0;
integer i,j;


//write logic
always@(posedge clk) begin
if(rst) begin
w_counter=3'b0;
r_counter=3'b0;
for(i=0;i<=7;i=i+1) begin
fifo[i]=0;
end
end
else if(write_en==1'b1 && read_en==1'b0) begin
if(w_counter<=7 ) begin
fifo[w_counter]=in;
w_counter=w_counter+1;
end
else if(w_counter>7) begin
w_counter=w_counter;
end
end
else if(write_en==1'b0 && read_en==1'b1) begin
if(~nill) begin
for(j=0;j<=7;j=j+1) begin
out[j]=fifo[r_counter];
r_counter=r_counter+1;
w_counter=w_counter-1;
end
end
end
end



// full and nill logic
always@(posedge clk) begin
if(w_counter>4'd7) begin
full=1'b1;
nill=1'b0;
end
else if(w_counter==4'd0) begin
full=1'b0;
nill=1'b1;
end
else begin
full=1'b0;
nill=1'b0;
end
end
endmodule



