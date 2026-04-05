`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2025 01:00:32 PM
// Design Name: 
// Module Name: clk_div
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


module clk_div(
    input clk,
    input rst,
    output reg c_div
);

    localparam constantNumber = 50000;
    reg [31:0] count;
    reg [31:0] next_count;
    reg next_c_div;


    always @(*) begin
        next_count = count;
        next_c_div = c_div;

        if (count == constantNumber - 1) begin
            next_count = 0;
            next_c_div = ~c_div;
        end else begin
            next_count = count + 1;
        end
    end


    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
            c_div <= 0;
        end else begin
            count <= next_count;
            c_div <= next_c_div;
        end
    end

endmodule
