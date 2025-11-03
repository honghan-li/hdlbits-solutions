module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);
    parameter A=0, B=1, C=2, D=3, E=4, F=5, G=6, H=7;
    reg [2:0] state, next;
    always @(*) begin
        case (state)
            A: next = s ? B : A;
            B: next = w ? D : C;
            C: next = w ? F : E;
            D: next = w ? G : F;
            E: next = B;
            F: next = w ? H : B;
            G: next = w ? B : H;
            H: next = w ? D : C;
        endcase
    end
    always @(posedge clk) begin
        if (reset) state = A;
        else state = next;
    end
    assign z = (state == H);
endmodule