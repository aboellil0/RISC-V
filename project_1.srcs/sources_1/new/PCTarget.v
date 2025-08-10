`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 08:26:20 PM
// Design Name: 
// Module Name: PCTarget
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





module  PCTarget (
    input [31:0] PC,
    input [31:0] ImmExt,
    output reg [31:0] PCTarget
);
    always @(*) begin
        PCTarget = PC + ImmExt; 
    end
endmodule