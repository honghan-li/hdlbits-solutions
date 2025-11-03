module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    wire cout[4:0];
    full_adder i0 (x[0], y[0], 0, sum[0], cout[0]);
    full_adder i1 (x[1], y[1], cout[0], sum[1], cout[1]);
    full_adder i2 (x[2], y[2], cout[1], sum[2], cout[2]);
    full_adder i3 (x[3], y[3], cout[2], sum[3], cout[4]);
    assign sum[4] = cout[4];
endmodule
​
module full_adder(
    input x, y, cin,
    output sum, cout );
    wire g = x & y;
    wire p = x ^ y;
    assign sum = p ^ cin;
    assign cout = g | (p & cin);
endmodule debugger eval code:4:13