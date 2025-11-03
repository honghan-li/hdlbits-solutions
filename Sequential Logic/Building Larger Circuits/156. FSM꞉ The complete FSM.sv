module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output shift_ena,
    output counting,
    input done_counting,
    output done,
    input ack );
    parameter A=0, B=1, C=2, D=3, E=4, F=5, G=6;
    reg [2:0] state, next;
    reg [2:0] count;
    
    always @(*) begin
        case (state)
            A: next = data ? B : A;
            B: next = data ? C : A;
            C: next = data ? C : D;
            D: next = data ? E : A;
            E: next = (count == 'd4) ? F : E;
            F: next = done_counting ? G : F;
            G: next = ack ? A : G;
            default: next = A;
        endcase
    end
    
    always @(posedge clk) begin
        if (state == E) begin
            if (count < 'd4) count++;
        end
        else count = 'd1;
    end
    
    always @(posedge clk) begin
        if (reset) state = A;
        else state = next;
    end
    
    assign shift_ena = (state == E);
    assign counting = (state == F);
    assign done = (state == G);
endmodule