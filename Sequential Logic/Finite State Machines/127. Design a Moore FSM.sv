module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
);
    reg [3:0] state, next;
    
    always @(*) begin
        case (1'b1)
            s[3]: next[3:1] = 3'b000;
            s[2]: next[3:1] = 3'b001;
            s[1]: next[3:1] = 3'b011;
            default: next[3:1] = 4'b111;
        endcase
        next[0] = (next[3:1] == state[3:1]) ? state[0] : (next[3:1] > state[3:1]);
    end
    
    always @(posedge clk) begin
        if (reset) begin
            state = 4'b1111;
        end
        else begin
            state = next;
        end
    end    
    assign {fr3, fr2, fr1, dfr} = state;
endmodule