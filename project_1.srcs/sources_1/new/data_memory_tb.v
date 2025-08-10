`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 08:30:30 PM
// Design Name: 
// Module Name: data_memory_tb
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




module data_memory_tb ();
    reg clk;
    reg [31:0] WriteData;
    reg [31:0] A; 
    reg WE;
    wire [31:0] ReadData;

    data_memory uut (
        .clk(clk),
        .WriteData(WriteData),
        .A(A),
        .WE(WE),
        .ReadData(ReadData)
    );

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk; 
        end
    end

    initial begin
        A = 32'h00000000; 
        WriteData = 32'hDEADBEEF; 
        WE = 0;

        #10 WE = 1; 
        #10 WE = 0; 

        #10 A = 32'h00000000; 
    end
endmodule
