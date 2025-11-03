module top_module (
    input clk,
    input [2:0] y,
    input x,
    output Y0,
    output z
);
    parameter A=0, B=1, C=2, D=3, E=4;
    always @(*) begin
        case (y)
            A: Y0 = x ? B : A;
            B: Y0 = x ? E : B;
            C: Y0 = x ? B : C;
            D: Y0 = x ? C : B;
            E: Y0 = x ? E : D;
        endcase
    end
    assign z = (y == D) || (y == E);
endmodule