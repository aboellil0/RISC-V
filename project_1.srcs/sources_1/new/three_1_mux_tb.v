`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 08:32:24 PM
// Design Name: 
// Module Name: three_1_mux_tb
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




module three_1_mux_tb (
);
    reg [31:0] a, b, c;
    reg [1:0] sel;
    wire [31:0] out;

    three_1_mux uut (
        .a(a),
        .b(b),
        .c(c),
        .sel(sel),
        .out(out)
    );

    initial begin
        a = 32'h00000001; b = 32'h00000002; c = 32'h00000003; 
        sel = 2'b00;
        #10;
        sel = 2'b01;
        #10;
        sel = 2'b10;
        #10;
        sel = 2'b11; 
        #10;
        $finish;
    end
endmodule