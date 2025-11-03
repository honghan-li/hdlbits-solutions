module top_module(
    input a, b, cin,
    output cout, sum );
    //wire g, p;
    wire g = a & b;
    wire p = a ^ b;
    assign sum = cin ^ p;
    assign cout = g | (p&cin);
endmodule