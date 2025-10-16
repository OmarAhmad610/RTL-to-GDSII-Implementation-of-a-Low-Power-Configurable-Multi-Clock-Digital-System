module FIFO_WR (
    input W_CLK,
    input W_RST,
    input W_INC,
    input [3:0] wq2_rptr,
    output [2:0] waddr,
    output reg [3:0] wptr_gray,
    output FULL
);

    reg [3:0] wptr;

    wire [3:0] wptr_gray_comb;

    assign wptr_gray_comb = (wptr >> 1) ^ wptr;

    assign FULL = wptr_gray_comb[3] != wq2_rptr[3] && wptr_gray_comb[2] != wq2_rptr[2] && wptr_gray_comb[1:0] == wq2_rptr[1:0];

    assign waddr = wptr[2:0];

    always @(posedge W_CLK or negedge W_RST) begin
        if (!W_RST) begin
            wptr <= 4'd0;
        end

        else if (W_INC && !FULL) begin
            wptr <= wptr + 4'd1;         
        end
    end

    always @(posedge W_CLK or negedge W_RST) begin
        if (!W_RST) begin
            wptr_gray <= 'd0;
        end

        else begin
            wptr_gray <= wptr_gray_comb;           
        end
    end
endmodule