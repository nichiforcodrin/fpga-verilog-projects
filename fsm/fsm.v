module fsm(
    input clk,
    input  reset,
    input transfer,
    input [1:0] in,
    output reg [1:0] fsm_out,
    output reg [2:0] cs, ns
    );
    
    wire n1, n2;
    sync sync_inst(.clk(clk), .din(transfer), .dout(n1));
    oneperiod oneperiod_inst(.clk(clk), .reset(reset), .din(n1), .dout(n2));
        
    parameter S0 = 3'd0;
    parameter S1 = 3'd1;
    parameter S2 = 3'd2;
    parameter S3 = 3'd3;
    parameter S4 = 3'd4;
    parameter S5 = 3'd5;
    
    always@(posedge clk)
    begin
        if(reset)
            cs <= 3'b000;
        else
            if(n2)
                cs <= ns;
    end
    
    always @(cs or in)
    begin
        casex({cs,in})
            5'b000_00, 5'b000_11: ns=S0;
            5'b000_01: ns=S1;
            5'b000_10: ns=S4;
            
            5'b001_0x: ns=S1;
            5'b001_10: ns=S2;
            5'b001_11: ns=S3;
            
            5'b010_00, 5'b000_11: ns=S3;
            5'b010_01, 5'b000_10: ns=S4;
            
            5'b011_x0: ns=S3;
            5'b011_x1: ns=S4;
            
            5'b100_0x, 5'b100_10: ns=S1;
            5'b100_11: ns=S5;
            
            5'b_101_xx: ns=S0;
            default : ns=S0;
        endcase
    end
        
    always @(cs or in)
    begin
        casex({cs,in})
            5'b000_00, 5'b000_11: fsm_out=2'b01;
            5'b000_01: fsm_out=2'b10;
            5'b000_10: fsm_out=2'b00;
            
            5'b001_0x, 5'b001_11: fsm_out=2'b11;
            5'b001_10: fsm_out=2'b00;
            
            5'b010_00, 5'b000_11: fsm_out=2'b00;
            5'b010_01, 5'b000_10: fsm_out=2'b10;
            
            5'b011_x0: fsm_out=2'b10;
            5'b011_x1: fsm_out=2'b01;
            
            5'b100_0x, 5'b100_10: fsm_out=2'b11;
            5'b100_11: fsm_out=2'b1100;
            
            5'b101_xx: fsm_out=2'b11;
            default : fsm_out=2'b00;
        endcase
    end
    
endmodule
