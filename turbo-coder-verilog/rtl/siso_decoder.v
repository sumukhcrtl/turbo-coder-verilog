`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:32:31 12/15/2022 
// Design Name: 
// Module Name:    siso_decoder 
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
module siso_decoder(parity_bits_in,encoder_in,decoder_out,clk
    );

input [7:0] parity_bits_in;
input encoder_in;
output reg decoder_out;
input clk;


always@(posedge clk) begin
case(parity_bits_in)
8'd0: begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd1:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd2:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd3:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd4:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd5:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd6:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd7:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd8:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd9:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd10:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd11:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd12:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd13:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd14:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd15:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd16:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd17:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd18:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd19:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd20:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd21:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd22:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd23:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd24:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd25:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd26:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd27:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd28:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0
	 ;
	 end
8'd29:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd30:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd31:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd32:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd33:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd34:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd35:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd36:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd37:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd38:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd39:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd40:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd41:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd42:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd43:begin 
    if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd44:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd45:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd46:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd47:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd48:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd49:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd50:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd51:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd52:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd53:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd54:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd55:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd56:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd57:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd58:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd59:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd60:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd61:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd62:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd63:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd64:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd65:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd66:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd67:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd68:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd69:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd70:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd71:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd72:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd73:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd74:begin 
	 if(encoder_in==1'b1)
	 decoder_out<=0;
	 else if(encoder_in==1'b0)
	 decoder_out<=1;
	 end
8'd75:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd76:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd77:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd78:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd79:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd80:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd81:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd82:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd83:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd84:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd85:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd86:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd87:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd88:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd89:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd90:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd91:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd92:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd93:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd94:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd95:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd96:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd97:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd98:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd99:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd100:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd101:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd102:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd103:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd104:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd105:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd106:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd107:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd108:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd109:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd110:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd111:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd112:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd113:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd114:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd115:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd116:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd117:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd118:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd119:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd120:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd121:begin 
	 if(encoder_in==1'b0)
	decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd122:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd123:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd124:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd125:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd126:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd127:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd128:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd129:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd130:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd131:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd132:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd133:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd134:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd135:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd136:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd137:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd138:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd139:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd140:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd141:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd142:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd143:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd144:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd145:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd146:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd147:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd148:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd149:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd150:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd151:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd152:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd153:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd154:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd155:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd156:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd157:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd158:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd159:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd160:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd161:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd162:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd163:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd164:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd165:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd166:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd167:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd168:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd169:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd170:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd171:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd172:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd173:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd174:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd175:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd176:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd177:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd178:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd179:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd180:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd181:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd182:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd183:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd184:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd185:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd186:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd187:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd188:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd189:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd190:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd191:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd192:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd193:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd194:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd195:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd196:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd197:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd198:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd199:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd200:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd201:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd202:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd203:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd204:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd205:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd206:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd207:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd208:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd209:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd210:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd211:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd212:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd213:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd214:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd215:begin 
    if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd216:begin 
    if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd217:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd218:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd219:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd220:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd221:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd222:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd223:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd224:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd225:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd226:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd227:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd228:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd229:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd230:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd231:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd232:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd233:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd234:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd235:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd236:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd237:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd238:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd239:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd240:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd241:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd242:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd243:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd244:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd245:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd246:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd247:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd248:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd249:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd250:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd251:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd252:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end
8'd253:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd254:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=0;
	 else if(encoder_in==1'b1)
	 decoder_out<=1;
	 end
8'd255:begin 
	 if(encoder_in==1'b0)
	 decoder_out<=1;
	 else if(encoder_in==1'b1)
	 decoder_out<=0;
	 end


default: decoder_out<=1'bx;
		


endcase
end

endmodule
