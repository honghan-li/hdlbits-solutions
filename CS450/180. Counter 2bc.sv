module top_module(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output [1:0] state
);
    always @(posedge clk, posedge areset) begin
        if (areset) state = 'b01;
        else if (train_valid) begin
            if (train_taken & state != 'b11) state++;
            else if (!train_taken & state != 'b00) state--;
        end
    end
endmodule