module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);
    wire [31:0] last;
    wire [31:0] outw;
    assign out = outw;
    always @(posedge clk) begin
        outw <= reset ? 32'b0: (outw | (~in & last));
        last <= in;
    end
endmodule