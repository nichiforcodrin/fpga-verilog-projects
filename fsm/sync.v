module sync(
    input clk,
    input din,
    output reg dout
    );
    
    reg n_int;
    
    always @(posedge clk)
        begin
            n_int <= din; // DFF1
            dout <= n_int; // DFF2
        end
        
endmodule
