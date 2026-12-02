`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 02:06:51 PM
// Design Name: 
// Module Name: TrafficTop
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TrafficTop(
input btnC, sw, clk,
output [1:0] psig, csig
    );
    //wire out;
    //assign btnC = ~out;
    Traffic DUT(
    .clk(clk),
    .rst(sw),
    .P(btnC),
    .csig(csig),
    .psig(psig)
    );
endmodule
