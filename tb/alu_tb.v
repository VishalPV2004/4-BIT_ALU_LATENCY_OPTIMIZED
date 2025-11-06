`timescale 1ns/1ps
module alu_tb;
    reg [3:0] A,B;
    reg [2:0] opcode;
    reg [1:0] shamt;
    reg shdir;
    wire [7:0] result;
    wire carry_out;
    alu_top dut(.A(A), .B(B), .opcode(opcode), .shamt(shamt), .shdir(shdir), .result(result), .carry_out(carry_out));
    initial begin
        A = 4'h0; B = 4'd0; opcode = 3'b000; shamt = 2'b00; shdir = 1'b0;
        #5 A = 4'ha; B = 4'd6; opcode = 3'b000;
        #5 opcode = 3'b001;
        #5 opcode = 3'b010;
        #5 A = 4'd15; B = 4'd3; opcode = 3'b011;
        #5 opcode = 3'b100; A = 4'b1100; B = 4'b1010;
        #5 opcode = 3'b101; A = 4'b0011; shamt = 2'b10; shdir = 1'b0;
        #5 opcode = 3'b101; shdir = 1'b1;
        #5 opcode = 3'b110; A = 4'b1111;
        #5 opcode = 3'b111;
        #10 $finish;
    end
    
    initial begin
        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);
    end
    
endmodule