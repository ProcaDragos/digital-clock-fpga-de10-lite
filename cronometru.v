`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2025 01:00:01 PM
// Design Name: 
// Module Name: cronometru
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


module cronometru(
    input CLOCK_50,        
    input [2:0] SW,       
    input KEY0,           
    output [6:0] HEX0, HEX1, HEX2, HEX3
);


    wire clk_1Hz;
    wire [15:0] time_bin;
    wire [3:0] ones, tens, hundreds, thousands;


    clk_div clkdiv_inst (
        .clk(CLOCK_50),
        .rst(~KEY0),
        .c_div(clk_1Hz)
    );


    tim_mng time_inst (
        .clk(clk_1Hz),
        .rst(~KEY0),
        .control(SW),
        .time_count(time_bin)
    );


    bintobcd conv_inst (
        .binary(time_bin),
        .thousands(thousands),
        .hundreds(hundreds),
        .tens(tens),
        .ones(ones)
    );

    hex_mng display_inst (
        .ones(ones),
        .tens(tens),
        .hundreds(hundreds),
        .thousands(thousands),
        .HEX0(HEX0),
        .HEX1(HEX1),
        .HEX2(HEX2),
        .HEX3(HEX3)
    );

endmodule
