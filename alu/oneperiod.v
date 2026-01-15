module oneperiod(
    input clk,
    input reset,
    input din,
    output dout
    );
    
    reg [1:0] cs, ns;
    
    always @(posedge clk)
        if(reset)
            cs <= 2'b00;
        else 
            cs <= ns;
            
    assign dout = (cs == 2'b01);
    
    always @*
        casex({cs,din})
            3'b000: ns = 2'b00; // S0, intrare 0
            3'b001: ns = 2'b01; // S0, intrare 1
            3'b010: ns = 2'b00; // S1, intrare 0
            3'b011: ns = 2'b10; // S1, intrare 1
            3'b101: ns = 2'b10; // S2, intrare 1
            3'b100: ns = 2'b00; // S2, intrare 0
            default: ns = 2'b00; // stare interzisa
        endcase
        
endmodule
