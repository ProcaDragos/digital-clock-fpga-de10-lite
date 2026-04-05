`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/14/2025 01:02:30 PM
// Design Name: 
// Module Name: tb_cronometru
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


`timescale 1ns/1ps

module tb_cronometru();

  
    reg CLOCK_50;
    reg [2:0] SW;
    reg KEY0;

    wire [6:0] HEX0, HEX1, HEX2, HEX3;

   
    cronometru uut (
        .CLOCK_50(CLOCK_50),
        .SW(SW),
        .KEY0(KEY0),
        .HEX0(HEX0),
        .HEX1(HEX1),
        .HEX2(HEX2),
        .HEX3(HEX3)
    );

   
    always #10 CLOCK_50 = ~CLOCK_50;

    initial begin
     
        CLOCK_50 = 0;
        KEY0 = 1;     
        SW = 3'b000;   

       
        #100 KEY0 = 0;  
        #100 KEY0 = 1;

     
   
        SW = 3'b001;       
        #100 SW = 3'b000;  

        
        #(50*5);

       
        SW = 3'b010;       
        #100 SW = 3'b000;

        #(50*3); 

       
   
        SW = 3'b001;       
        #100 SW = 3'b000;
        #(50*3);

       
     
        SW = 3'b011;       
        #100 SW = 3'b000;
        #(50*2);

       
        $stop;
    end

endmodule
