module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q );
    wire [15:0] [15:0] next;
    wire [15:0] [15:0] q2;
    assign q2 = q;
    
    genvar i, j;
    generate
        for (i = 0; i < 16; i++) begin : gen_i
            for (j = 0; j < 16; j++) begin : gen_j
                wire [3:0] count = 
                q2[(i + 16 - 1) % 16][j] +
                q2[(i + 16 + 1) % 16][j] +
                q2[i][(j + 16 - 1) % 16] +
                q2[i][(j + 16 + 1) % 16] +
                q2[(i + 16 - 1) % 16][(j + 16 - 1) % 16] +
                q2[(i + 16 - 1) % 16][(j + 16 + 1) % 16] +
                q2[(i + 16 + 1) % 16][(j + 16 - 1) % 16] +
                q2[(i + 16 + 1) % 16][(j + 16 + 1) % 16];
                
                assign next[i][j] = (count == 3'd2) ? q2[i][j] :
                                 (count == 4'd3) ? 1'b1 : 1'b0;
            end
        end
    endgenerate
    
    always @(posedge clk) begin
        if (load) q = data;
        else q = next;
    end
endmodule
    debugger eval code:4:13