module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output done); //
    parameter B1=0, B2=1, B3=2, WAIT=3;
    reg [2:0] state, next;
    // State transition logic (combinational)
    always @(*) begin
        case (state)
            B1: next = in[3] ? B2 : WAIT;
            B2: next = B3;
            B3: next = B1;
            WAIT: next = in[3] ? B2 : WAIT;
        endcase
    end
    // State flip-flops (sequential)
    always @(posedge clk) begin
        if (reset) state = WAIT;
        else state = next;
    end
    // Output logic
    assign done = (state == B1);
endmodule