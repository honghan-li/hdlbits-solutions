module top_module (
    input clk,
    input reset,      // Synchronous reset
    output shift_ena);
    reg [2:0] count;
    always @(posedge clk) begin
        if (reset) count = 'd0;
        else if (count < 'd4) count++;
    end
    assign shift_ena = count != 'd4; 
endmodule