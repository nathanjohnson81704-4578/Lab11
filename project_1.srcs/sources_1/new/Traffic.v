`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 02:05:17 PM
// Design Name: 
// Module Name: Traffic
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


module Traffic(
csig, psig, P, rst, clk
    );
    input P, rst, clk;
    output [1:0] csig, psig;
    
    localparam ST0=2'b00,
               ST1=2'b01,
               ST2=2'b10,
               ST3=2'b11;
    
    reg [1:0] state, next_state;
    
    reg [1:0] car=2'b00;
    reg [1:0] ped=2'b00;
    
     always@( posedge clk or posedge rst)
    begin
    if(rst)
        state <= ST0;
    else begin
        state <= next_state;
    end
end
    
    always @(*) begin
    next_state <= state;
    case(state)
        ST0: begin
             car <= 2'b00;
             ped <= 2'b00;
             if (P)
                next_state <= ST1;
             else 
                next_state <= ST0;
             end
        ST1: begin
                car <= 2'b01;
                ped <= 2'b00;
                next_state <= ST2;
             end
        ST2: begin
                car <= 2'b10;
                ped <= 2'b10;
                next_state <= ST3;
             end
        ST3: begin
                car <= 2'b10;
                ped <= 2'b01;
                next_state <= ST0;
             end
    endcase

end
assign csig = car;
assign psig = ped;    
    
endmodule
