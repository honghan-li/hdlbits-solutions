module top_module(
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
    localparam n = $bits(sum) >> 2;
    wire [99:0] c;
    generate
        genvar i;
        for (i = 0; i < n; i++) begin : loop
            bcd_fadd(a[4*(i+1)-1:4*i], b[4*(i+1)-1:4*i], i == 0 ? cin : c[i-1], c[i], sum[4*(i+1)-1:4*i]);
        end
    endgenerate
    assign cout = c[99];
endmodule