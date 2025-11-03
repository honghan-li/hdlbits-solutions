module top_module (
    input clock,
    input a,
    output p,
    output q );
    wire clkn = !clock;
    
    always @(*) begin
        if (clock) p = a;
    end
    
    always @(posedge clkn) begin
        q = a;
    end
endmodule