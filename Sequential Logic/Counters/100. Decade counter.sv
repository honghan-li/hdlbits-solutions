module top_module (
    input clk,
    input reset,        // Synchronous active-high reset
    output [3:0] q);
    wire [3:0] out;
    assign q = out;
    always @(posedge clk) begin
        if (reset || out == 4'd9) out = 4'd0;
        else out = out + 1;
    end
endmodule