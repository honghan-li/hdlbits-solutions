module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    assign ena[1] = (q[3:0] == 4'd9);
    assign ena[2] = (ena[1] && q[7:4] == 4'd9);
    assign ena[3] = (ena[2] && q[11:8] == 4'd9);
    decade dec0 (clk, reset, 1'b1, q[3:0]);
    decade dec1 (clk, reset, ena[1], q[7:4]);
    decade dec2 (clk, reset, ena[2], q[11:8]);
    decade dec3 (clk, reset, ena[3], q[15:12]);
endmodule
​
module decade (
    input clk,
    input reset,
    input enable,
    output [3:0] q);
    wire [3:0] out;
    assign q = out;
    always @(posedge clk) begin
        if (reset) out = 4'd0;
        else if (enable)
            if (out == 4'd9) out = 4'd0;
            else out++;
    end
endmodule