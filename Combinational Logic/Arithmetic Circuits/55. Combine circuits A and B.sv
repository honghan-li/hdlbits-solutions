module top_module (input x, input y, output z);
    wire [3:0] zarr;
    A IA1 (x, y, zarr[0]);
    B IB1 (x, y, zarr[1]);
    A IA2 (x, y, zarr[2]);
    B IB2 (x, y, zarr[3]);
    assign z = (zarr[0] | zarr[1]) ^ (zarr[2] & zarr[3]);
endmodule
​
module A (input x, input y, output z);
    assign z = (x ^ y) & x;
endmodule
​
module B (input x, input y, output z);
    assign z = ~(x ^ y);
endmodule debugger eval code:4:13