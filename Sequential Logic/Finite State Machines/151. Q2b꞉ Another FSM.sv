module top_module (
    input clk,
    input resetn,    // active-low synchronous reset
    input x,
    input y,
    output f,
    output g
); 
    parameter A=0, B=1, C=2, D=3, E=4, F=5, G=6, H=7, I=8, J=9;
    reg [3:0] state, next;
    always @(*) begin
        case (state)
            A: next = B;
            B: next = C;
            C: next = x ? D : C;
            D: next = x ? D : E;
            E: next = x ? G : C;
            G: next = y ? J : H;
            H: next = y ? J : I;
            I: next = I;
            J: next = J;
        endcase
    end
    always @(posedge clk) begin
        if (!resetn) state = A;
        else state = next;
    end
    assign f = state == B;
    assign g = state == G || state == H || state == J;
endmodule