module top_module (
    input a,
    input b,
    input c,
    input d,
    output q );//
​
    wire is_odd = a + b + c + d;
    assign q = !is_odd; // Fix me
​
endmodule