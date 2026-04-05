`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2025 01:00:53 PM
// Design Name: 
// Module Name: time_mng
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


module tim_mng(
    input clk,
    input rst,
    input [2:0] control,   
    output reg [15:0] time_count
);

    reg running;
    reg [15:0] next_time_count;
    reg next_running;

  
    always @(*) begin
     
        next_time_count = time_count;
        next_running    = running;

        case (control)
            3'b001: next_running = 1;           
            3'b010: next_running = 0;           
            3'b011: begin                        
                next_running = 0;
                next_time_count = 0;
            end
            default: ;                           
        endcase

      
        if (next_running)
            next_time_count = next_time_count + 1;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            time_count <= 0;
            running    <= 0;
        end else begin
            time_count <= next_time_count;
            running    <= next_running;
        end
    end

endmodule
