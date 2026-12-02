`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 02:06:14 PM
// Design Name: 
// Module Name: TrafficTest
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


module TrafficTest(

    );
    reg clk, rst, P;
    wire [1:0] car, ped;
    
    Traffic test(
.clk(clk),
.rst(rst),
.P(P),
.csig(car),
.psig(ped)
);

    initial begin
    rst = 1;clk=0;P=0;#10;
    clk=1;
    rst = 1;#10;clk=0;
    clk=0;#10;
    rst = 0; 
    P = 1; clk=0; #10;
    clk=1;#10;
    P = 0; clk=0; #10;
    clk=1;#10;
    P = 1; clk=0; #10;
    clk=1;#10;
    P = 0; clk=0; #10;
    clk=1;#10;
    P = 1; clk=0; #10;
    clk=1;#10;
    P = 0; clk=0; #10;
    clk=1;#10;
    P = 1; clk=0; #10;
    clk=1;#10;
    $stop;
    end
endmodule
