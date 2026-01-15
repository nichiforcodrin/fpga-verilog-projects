`define ADD 3'b000
`define SUB 3'b001
`define OR  3'b010
`define AND 3'b011
`define XOR 3'b100

module ALU(
        input [2:0] oper,
        input [3:0] a,
        input [3:0] b,
        
        output reg [3:0] c
    );
    
    always@(a or b or oper) begin
        casex(oper)
            `ADD : c = a + b;
            `SUB : c = a - b;
            `OR  : c = a | b; 
            `AND : c = a & b;
            `XOR : c = a ^ b;
        endcase
    end
    
endmodule
