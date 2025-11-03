module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire c1, c2;
    wire [31:0] b2;
    assign b2 = (b ^ {32{sub}}) + sub;
    add16 inst1 (a[15:0], b2[15:0], 0, sum[15:0], c1);
    add16 inst2 (a[31:16], b2[31:16], c1, sum[31:16], c2);
endmodule