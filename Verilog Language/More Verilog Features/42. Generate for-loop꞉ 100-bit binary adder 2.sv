module top_module(
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    reg g, p, c;
    always @(*) begin
        for(int i = 0; i < $bits(cout); i++) begin
            g = a[i] & b[i];
            p = a[i] ^ b[i];
            c = i != 0 ? cout[i-1] : cin;
            cout[i] = g | (p & c);
            sum[i] = c ^ p;
        end
    end
endmodule