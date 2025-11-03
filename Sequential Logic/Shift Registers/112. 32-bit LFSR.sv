module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'h1
    output [31:0] q
); 
    wire [31:0] qn;
    always @(posedge clk) begin
        if (reset) q = 32'h1;
        else begin 
            qn = {q[0], q[31:1]};
            qn ^= (q[0] << 21);
            qn ^= (q[0] << 1);
            qn ^= q[0];
            q <= qn;
        end
    end
endmodule