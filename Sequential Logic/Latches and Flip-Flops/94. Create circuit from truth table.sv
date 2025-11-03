module top_module (
    input clk,
    input j,
    input k,
    output Q); 
    wire q;
    assign Q = q;
    always @(posedge clk) begin
        if (j ^ k) q <= j ? 1'b1 : 1'b0;
        else q <= j ? ~q : q;
    end
endmodule