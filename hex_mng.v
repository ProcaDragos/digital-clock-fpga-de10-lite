`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2025 01:01:42 PM
// Design Name: 
// Module Name: hex_mng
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


module hex_mng(
    input [3:0] ones,
    input [3:0] tens,
    input [3:0] hundreds,
    input [3:0] thousands,
    output [6:0] HEX0,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [6:0] HEX3
);
    hex H0 (.bcd(ones),     .seg(HEX0));
    hex H1 (.bcd(tens),     .seg(HEX1));
    hex H2 (.bcd(hundreds), .seg(HEX2));
    hex H3 (.bcd(thousands),.seg(HEX3));
endmodule
