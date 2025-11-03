module top_module(
    input [7:0] in,
    output [7:0] out
);
    integer i = 0;
    always @(*) begin
        for (integer i = 0; i < 'd8; i++) begin
            out[i] = in['d7-i];
        end
    end
endmodule