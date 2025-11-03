module top_module (
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    input [3:0] e,
    output [3:0] q );
    assign q = (c == 'd0) ? b : (c == 'd1) ? e : (c == 'd2) ? a : (c == 'd3) ? d : 'hf;
endmodule