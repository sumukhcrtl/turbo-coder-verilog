`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:51:57 11/22/2022 
// Design Name: 
// Module Name:    interleaver 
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
module interleaver(in,out,clk
    );

input in,clk;
output reg [7:0] out;
reg [3:0] counter= 4'd0;


always@(posedge clk) begin
case(counter)
4'd0: begin out[1]<=in; counter<=counter+1; end
4'd1: begin out[2]<=in; counter<=counter+1; end
4'd2: begin out[5]<=in; counter<=counter+1; end
4'd3: begin out[0]<=in; counter<=counter+1; end
4'd4: begin out[6]<=in; counter<=counter+1; end
4'd5: begin out[7]<=in; counter<=counter+1; end
4'd6: begin out[3]<=in; counter<=counter+1; end
4'd7: begin out[4]<=in; counter<=counter+1; end
default begin out<=out; counter<=counter; end
endcase
end
endmodule
