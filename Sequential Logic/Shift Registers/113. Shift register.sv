module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);
    wire [3:0] outw;
    assign out = outw[3];
    always @(posedge clk) begin
        if (!resetn) outw = 4'd0;
        else outw = {outw[2:0], in};
    end
endmodule