module top_module(
    input clk,
    input areset,
​
    input  predict_valid,
    input  [6:0] predict_pc,
    output predict_taken,
    output [6:0] predict_history,
​
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);
    reg  [1:0] pht [127:0];
    wire [6:0] pxor;
    wire [6:0] txor;
    assign pxor = predict_pc ^ predict_history;
    assign txor = train_pc ^ train_history;
    assign predict_taken = pht[pxor][1];
    
    integer i;
    always @(posedge clk, posedge areset) begin
        if (areset) begin
            predict_history <= 'd0;
            for (i = 0; i < 128; i++) pht[i] = 'b01;
        end
        else begin
            if (train_valid) begin
                if (train_taken && (pht[txor] != 'b11)) pht[txor] <= pht[txor] + 1;
                else if (!train_taken && (pht[txor] != 'b00)) pht[txor] <= pht[txor] - 1;
            end
​
            if (train_valid && train_mispredicted) predict_history <= (train_history << 1) | train_taken;
            else if (predict_valid) predict_history <= (predict_history << 1) | predict_taken;
        end
    end
endmodule
