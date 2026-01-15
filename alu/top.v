`timescale 1ns / 1ps
module top(
        input clk,
        input reset,
        input start,
        input [3:0] a,
        input [3:0] b,
        input [2:0] oper,
        output reg [3:0] c
    );
    wire n1, n2;
    wire [3:0] alu_out;
    sync sync_inst(
        .clk(clk),
        .din(start),
        .dout(n1)
    );
    oneperiod onep_inst(
        .clk(clk),
        .reset(reset),
        .din(n1),
        .dout(n2)
    );
    ALU alunelu(
        .a(a),
        .b(b),
        .oper(oper),
        .c(alu_out)
    );
    
    always@(posedge clk) begin 
        if(reset)
            c <= 4'b0000;
        else if(n2)
            c <= alu_out;
    end
endmodule
