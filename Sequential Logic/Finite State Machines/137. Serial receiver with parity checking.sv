module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
​
    // Modify FSM and datapath from Fsm_serialdata
    parameter IDLE=0, TRANS=1, DONE=2, SKIP=3;
    reg [1:0] state, next;
    reg [3:0] count;
    reg [9:0] out;
    reg odd;
    
    parity inst (clk, state != TRANS, in, odd);
    
    // Use FSM from Fsm_serial
    always @(*) begin
        case (state)
            IDLE, DONE: next = in ? IDLE : TRANS;
            TRANS: next = (count == 4'd9) ? (in ? (odd ? DONE : IDLE) : SKIP) : TRANS;
            SKIP: next = in ? IDLE : SKIP;
        endcase;
    end
    always @(posedge clk) begin
        if (reset) begin
            state = IDLE;
            count = 4'd0;
            out = 10'd0;
        end
        else begin
            if (state == TRANS) begin
                if (count < 4'd9) begin
                    out[count] = in;
                    count++;
                end
            end
            else count = 4'd0;
            if (state != TRANS && state != DONE && state != SKIP) out = 10'd0;
            state = next;
            out_byte = out[7:0];
            //out_byte = state;
        end
    end
    assign done = (state == DONE);
endmodule