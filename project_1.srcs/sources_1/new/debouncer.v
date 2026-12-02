`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 04:24:15 PM
// Design Name: 
// Module Name: debouncer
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


module debouncer(
input wire clk,
input wire rst_n,
input wire raw,
output reg stable
    );
    parameter COUNT = 20_000;
    
    reg [15:0] timer;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            stable <= 1'b0;
            timer <= 0;
        end else if (raw != stable) begin
            timer <= 0;
            stable <= stable;
        end else begin
            if (timer <COUNT)
                timer <= timer + 1;
            else 
                stable <= raw;
            end
        end    
endmodule
