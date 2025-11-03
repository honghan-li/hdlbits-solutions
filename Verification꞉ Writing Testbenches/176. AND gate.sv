module top_module();
    reg [1:0] in;
    reg out;
    initial begin
        in = 'd0;
        #10 in++;
        #10 in++;
        #10 in++;
    end
    andgate inst (in, out);
endmodule