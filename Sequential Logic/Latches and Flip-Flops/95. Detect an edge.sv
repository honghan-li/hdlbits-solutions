module top_module (
    input clk,
    input [7:0] in,
    output [7:0] pedge
);
    single_edge in0 (clk, in[0], pedge[0]);
    single_edge in1 (clk, in[1], pedge[1]);
    single_edge in2 (clk, in[2], pedge[2]);
    single_edge in3 (clk, in[3], pedge[3]);
    single_edge in4 (clk, in[4], pedge[4]);
    single_edge in5 (clk, in[5], pedge[5]);
    single_edge in6 (clk, in[6], pedge[6]);
    single_edge in7 (clk, in[7], pedge[7]);
endmodule
​
module single_edge (
    input clk,
    input in,
    output pedge
);
    wire q;
    always @(posedge clk) begin
        if (in & ~q) pedge <= 1;
        else pedge <= 0;
        q <= in;
    end
endmodule debugger eval code:4:13