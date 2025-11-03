`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
    wire ab, cd, wout;
    assign ab = a & b;
    assign cd = c & d;
    assign wout = ab | cd;
    assign out = wout;
    assign out_n = ~wout;
endmodule