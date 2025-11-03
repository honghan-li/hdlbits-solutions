module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
    parameter IDLE=0, TRANS=1, DONE=2, SKIP=3;
    reg [1:0] state, next;
    reg [3:0] count;
    reg [7:0] out;
    // Use FSM from Fsm_serial
    always @(*) begin
        case (state)
            IDLE, DONE: next = in ? IDLE : TRANS;
            TRANS: next = (count == 4'd8) ? (in ? DONE : SKIP) : TRANS;
            SKIP: next = in ? IDLE : SKIP;
        endcase;
    end
    always @(posedge clk) begin
        if (reset) begin
            state = IDLE;
            count = 4'd0;
        end
        else begin
            if (state == TRANS) begin
                if (count < 4'd8) begin
                    out[count] = in;
                    count++;
                end
            end
            else count = 0;
            state = next;
            out_byte = out;
        end
    end
    assign done = (state == DONE);
    // New: Datapath to latch input bits.
endmodule