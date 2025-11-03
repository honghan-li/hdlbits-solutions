module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack );
    parameter A=0, B=1, C=2, D=3, E=4, F=5, G=6;
    reg [2:0] state, next;
    reg [2:0] count4;
    reg [9:0] q;
    
    always @(*) begin
        case (state)
            A: next = data ? B : A;
            B: next = data ? C : A;
            C: next = data ? C : D;
            D: next = data ? E : A;
            E: next = (count4 == 'd4) ? F : E;
            F: next = (count == 'd0 && q == 'd999) ? G : F;
            G: next = ack ? A : G;
            default: next = A;
        endcase
    end
    
    always @(posedge clk) begin
        if (state == E) begin
            if (count4 < 'd4) count4++;
        end
        else count4 = 'd1;
    end
    
    always @(posedge clk) begin
        if (state == E) count = count << 1 | data;
        else if (state == F) begin
            if (q == 'd999 && count > 'd0) count--;
        end
        else count = 'd0;
    end
    
    always @(posedge clk) begin
        if (state == F) q = (q + 1) % 1000;
        else q = 9'd0;
    end
    
    always @(posedge clk) begin
        if (reset) state = A;
        else state = next;
    end
​
    assign counting = (state == F);
    assign done = (state == G);
endmodule