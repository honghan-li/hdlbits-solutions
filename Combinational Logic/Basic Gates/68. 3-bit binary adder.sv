module top_module(
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );
    full_adder i0(a[0], b[0], cin, cout[0], sum[0]);
    full_adder i1(a[1], b[1], cout[0], cout[1], sum[1]);
    full_adder i2(a[2], b[2], cout[1], cout[2], sum[2]);
endmodule
​
module full_adder(
    input a, b,
    input cin,
    output cout, sum );
    wire g = a & b;
    wire p = a ^ b;
    assign sum = cin ^ p;
    assign cout = g | (p & cin);
endmodule debugger eval code:4:13