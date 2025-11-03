module top_module ();
    reg t, reset, clk, q;
    initial begin;
        clk = 0;
        reset = 1;
        t = 0;
        #5;
        clk = 1;
        #5;
        reset = 0;
        #5;
        clk = 0;
        t = 1;
        #5 clk = 1;
    end
    tff inst (clk, reset, t, q);
endmodule