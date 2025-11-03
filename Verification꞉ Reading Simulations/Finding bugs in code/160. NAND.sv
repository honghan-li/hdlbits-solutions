module top_module (input a, input b, input c, output out);//
    
    wire outn;
    assign out = ~outn;
        andgate inst1 ( outn, a, b, c, 'd1, 'd1 );
​
endmodule