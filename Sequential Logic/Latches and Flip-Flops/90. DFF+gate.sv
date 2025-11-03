module top_module (
    input clk,
    input in, 
    output out);
    wire q;
    assign out = q;
    always @(posedge clk) q <= in ^ q;
endmodule