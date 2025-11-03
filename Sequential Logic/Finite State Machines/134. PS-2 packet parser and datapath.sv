module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
    output done); //
    parameter B1=0, B2=1, B3=2, DONE=3;
    reg [2:0] state, next;
    reg [23:0] data;
    // FSM from fsm_ps2
    always @(*) begin
        case (state)
            B1, DONE: begin
                next = in[3] ? B2 : B1;
                data[23:16] = in;
            end
            B2: begin
                next = B3;
                data[15:8] = in;
            end
            B3: begin
                next = DONE;
                data[7:0] = in;
            end
        endcase
    end
​
    always @(posedge clk) begin
        if (reset) state = B1;
        else begin
            state = next;
            out_bytes = data;
        end
    end
    assign done = (state == DONE);
    // New: Datapath to store incoming bytes.
    
endmodule