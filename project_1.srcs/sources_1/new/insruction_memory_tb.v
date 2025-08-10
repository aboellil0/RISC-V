`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/27/2025 08:31:38 PM
// Design Name: 
// Module Name: insruction_memory_tb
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

module insruction_memory_tb ();
    reg [31:0] PC;
    wire [31:0] Instr;

    // Instantiate the instruction memory module
    instruction_memory uut (
        .PC(PC),
        .Instr(Instr)
    );

    initial begin
        #1; // let memory initialize

        PC = 32'd72;  // 72 bytes = memory[18]

        #10;

        if (Instr == 32'h00000083) begin
            $display("Test passed: Instr = %h", Instr);
        end else begin
            $display("Test failed: Instr = %h", Instr);
        end

        $finish;
    end
endmodule
