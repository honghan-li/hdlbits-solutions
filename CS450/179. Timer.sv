module top_module(
    input clk, 
    input load, 
    input [9:0] data, 
    output tc
);
    reg [9:0] count;
    always @(posedge clk) begin
        if (load) count <= data;
        else if (count > 'd0) count <= count - 1;
    end
    assign tc = (count == 'd0);
endmodule