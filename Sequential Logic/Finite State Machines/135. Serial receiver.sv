module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output done
); 
    parameter IDLE=0, TRANS=1, DONE=2, SKIP=3;
    reg [1:0] state, next;
    reg [4:0] count;
    always @(*) begin
        case (state)
            IDLE, DONE: next = in ? IDLE : TRANS;
            TRANS: next = (count == 4'd8) ? (in ? DONE : SKIP) : TRANS;
            SKIP: next = in ? IDLE : SKIP;
        endcase
    end
    always @(posedge clk) begin
        if (reset) begin
            state = IDLE;
            count = 4'd0;
        end
        else begin
            if (state == TRANS) begin
                if (count < 4'd8) count++;
            end
            else count = 0;
            state = next;
        end
    end
    assign done = (state == DONE);
endmodule