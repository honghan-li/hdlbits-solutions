module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire c1, c2, c3;
    wire [15:0] out [1:0];
    add16 inst1 (a[15:0], b[15:0], 0, sum[15:0], c1);
    add16 inst2 (a[31:16], b[31:16], 0, out[0], c2);
    add16 inst3 (a[31:16], b[31:16], 1, out[1], c3);
    always @(*) begin
        if (c1 == 1'b0)
            sum[31:16] <= out[0];
        else
            sum[31:16] <= out[1];
    end
endmodule debugger eval code:4:13