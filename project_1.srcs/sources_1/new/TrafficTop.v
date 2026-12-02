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

    debouncer USE(
    .raw(btnC),
    .stable(pass),
    .clk(clk),
    .rst_n(rst)
    );

    Traffic DUT(
    .clk(clk),
    .rst(sw),
    .P(pass),
    .csig(csig),
    .psig(psig)
    );
endmodule
