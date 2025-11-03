module top_module(
    input clk,
    input reset,
    input ena,
    output pm,
    output [7:0] hh,
    output [7:0] mm,
    output [7:0] ss);
    
    wire he1, he0, me1, me0, se1;
    wire hl1, hl0, ml1, sl1;
    
    assign sl1 = ena && (ss == 8'h59);
    assign ml1 = sl1 && (mm == 8'h59);
    assign hl0 = ml1 && (hh == 8'h12);
    assign hl1 = hl0;
    
    assign se1 = ena && (ss[3:0] == 4'h9);
    assign me1 = me0 && (mm[3:0] == 4'h9);
    assign he1 = he0 && (hh[3:0] == 4'h9);
    
    assign me0 = sl1;
    assign he0 = ml1;
    
    bcd h1 (clk, reset, hl1, 4'd0, 4'd1, he1, hh[7:4]);
    bcd h0 (clk, reset, hl0, 4'd1, 4'd2, he0, hh[3:0]);
​
    bcd m1 (clk, reset, ml1, 4'd0, 4'd0, me1, mm[7:4]);
    bcd m0 (clk, reset, 'b0, 4'd0, 4'd0, me0, mm[3:0]);
    
    bcd s1 (clk, reset, sl1, 4'd0, 4'd0, se1, ss[7:4]);
    bcd s0 (clk, reset, 'b0, 4'd0, 4'd0, ena, ss[3:0]);
​
    always @(posedge clk) begin
        if (reset) pm = 'b0;
        else if (he0 && hh == 8'h11) pm = !pm;
    end
endmodule
module bcd(
    input clk,
    input reset,
    input load,
    input [3:0] b,
    input [3:0] r,
    input enable,
    output [3:0] q);
    
    wire [3:0] out;
    assign q = out;
    always @(posedge clk) begin
        if (reset) out = r;
        else if (load) out = b;
        else if (enable) begin
            if (out == 4'd9) out = 4'd0;
            else out++;
        end
    end
endmodule debugger eval code:4:13