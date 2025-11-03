module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging );
    parameter L=0, R=1, LF=2, RF=3, LD=4, RD=5, DEAD=6;
    reg [2:0] state, next;
    reg [4:0] fcount;
    always @(*) begin
        case (state)
            L:  next = ground ? (dig ? LD : (bump_left ? R : L)) : LF;
            R:  next = ground ? (dig ? RD : (bump_right ? L : R)) : RF;
            LF: next = ground ? L : LF;
            RF: next = ground ? R : RF;
            LD: next = ground ? LD : LF;
            RD: next = ground ? LD : RF;
            DEAD: next = DEAD;
        endcase
        if (fcount == 5'd20 && !((next == LF) || (next == RF))) next = DEAD;
    end
    always @(posedge clk, posedge areset) begin
        if (areset) begin
            state = L;
            fcount = 5'd0;
        end
        else begin
            if ((state == LF) || (state == RF)) begin
                if (fcount < 5'd20) fcount = fcount + 1;
            end
            else if (fcount != 5'd20) fcount = 5'd0;
            state = next;
        end
    end
    assign walk_left = (state == L);
    assign walk_right = (state == R);
    assign aaah = (state == LF) || (state == RF);
    assign digging = (state == LD) || (state == RD);
endmodule