module top_module(
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );
    wire [100:0] add = a + b + cin;
    assign sum = add[99:0];
    assign cout = add[100];
endmodule