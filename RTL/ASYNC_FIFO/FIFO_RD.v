module FIFO_RD (
    input R_CLK,
    input R_RST,
    input R_INC,
    input [3:0] rq2_wptr,
    output [2:0] raddr,
    output reg [3:0] rptr_gray,
    output EMPTY
);

    reg [3:0] rptr;

    wire [3:0] rptr_gray_comb;

    assign rptr_gray_comb = (rptr >> 1) ^ rptr;

    assign EMPTY = (rq2_wptr == rptr_gray_comb);

    assign raddr = rptr[2:0];

    always @(posedge R_CLK or negedge R_RST) begin
        if (!R_RST) begin
            rptr <= 4'd0;
        end

        else if (R_INC && !EMPTY) begin
            rptr <= rptr + 4'd1;
        end
    end

    always @(posedge R_CLK or negedge R_RST) begin
        if (!R_RST) begin
            rptr_gray <= 'd0;
        end

        else begin
            rptr_gray <= rptr_gray_comb;
        end
    end
endmodule