module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    input w,
    output z
);
    parameter A=0, B=1, C=2, D=3, E=4, F=5;
    reg [3:1] state, next;
    always @(*) begin
        case (state)
            A: next = w ? B : A;
            B: next = w ? C : D;
            C: next = w ? E : D;
            D: next = w ? F : A;
            E: next = w ? E : D;
            F: next = w ? C : D;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state = A;
        else state = next;
    end
    assign z = (state == E) || (state == F);
endmodule