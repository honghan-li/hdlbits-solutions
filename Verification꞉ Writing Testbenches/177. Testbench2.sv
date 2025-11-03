module top_module();
    reg [2:0] s;
    reg in, clk, out;
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    initial begin
        in = 0;
        s = 'd2;
        @(negedge clk);
        s = 'd6;
        @(negedge clk);
        in = 1;
        s = 'd2;
        @(negedge clk);
        in = 0;
        s = 'd7;
        @(negedge clk);
        in = 1;
        s = 'd0;
        #30;
        in = 0;
    end
    q7 inst (clk, in, s, out);
endmodule