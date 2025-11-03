module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err);
    parameter A=0, B=1, C=2, D=3, E=4, F=5, G=6, H=7, I=8, J=9;
    reg [3:0] state, next;
    
    always @(*) begin
        case (state)
            A: next = in ? B : A;
            B: next = in ? C : A;
            C: next = in ? D : A;
            D: next = in ? E : A;
            E: next = in ? F : A;
            F: next = in ? G : I;
            G: next = in ? H : J;
            H: next = in ? H : A;
            I: next = in ? B : A;
            J: next = in ? B : A;
        endcase
    end
    
    always @(posedge clk) begin
        if (reset) state = A;
        else state = next;
    end
    
    assign disc = state == I;
    assign flag = state == J;
    assign err = state == H;
endmodule