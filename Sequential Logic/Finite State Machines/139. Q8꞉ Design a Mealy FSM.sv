module top_module (
    input clk,
    input aresetn,    // Asynchronous active-low reset
    input x,
    output z ); 
    parameter A=0, B=1, C=2;
    wire [1:0] state, next;
    wire areset = !aresetn;
    
    always @(*) begin
        case (state)
            A: begin
                next = x ? A : B;
                z = 'b0;
            end
            B: begin
                next = x ? A : C;
                z = x ? 'b1 : 'b0;
            end
            C: begin
                next = x ? A : C;
                z = 'b0;
            end
        endcase
    end
    
    always @(posedge clk, posedge areset) begin
        if (areset) state = C;
        else state = next;
    end
endmodule