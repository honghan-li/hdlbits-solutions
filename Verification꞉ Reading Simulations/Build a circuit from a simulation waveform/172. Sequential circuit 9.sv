module top_module (
    input clk,
    input a,
    output [3:0] q );
    
    always @(posedge clk) begin
        if (a) q = 'd4;
        else q = (q + 1) % 'd7;
    end
endmodule