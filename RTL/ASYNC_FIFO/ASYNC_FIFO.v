module ASYNC_FIFO #(parameter DATA_WIDTH = 8)(
    input W_CLK,
    input W_RST,
    input W_INC,
    input R_CLK,
    input R_RST,
    input R_INC,
    input [DATA_WIDTH-1:0] WR_DATA,
    output [DATA_WIDTH-1:0] RD_DATA,
    output FULL,
    output EMPTY
);

    wire [3:0] wq2_rptr, rq2_wptr, wptr_gray, rptr_gray;
    wire [2:0] waddr, raddr;
    wire bus_enable_W, enable_pulse_W, bus_enable_R, enable_pulse_R;

    FIFO_WR U0 (
        .W_CLK(W_CLK),
        .W_RST(W_RST),
        .W_INC(W_INC),
        .wq2_rptr(wq2_rptr),
        .waddr(waddr),
        .wptr_gray(wptr_gray),
        .FULL(FULL)
    );

    FIFO_RD U1 (
        .R_CLK(R_CLK),
        .R_RST(R_RST),
        .R_INC(R_INC),
        .rq2_wptr(rq2_wptr),
        .raddr(raddr),
        .rptr_gray(rptr_gray),
        .EMPTY(EMPTY)
    );

    DF_SYNC #(.NUM_STAGES(2), .BUS_WIDTH(4)) U2 (
        .CLK(W_CLK),
        .RST(W_RST),
        .ASYNC(rptr_gray),
        .SYNC(wq2_rptr)
    );

    DF_SYNC #(.NUM_STAGES(2), .BUS_WIDTH(4)) U3 (
        .CLK(R_CLK),
        .RST(R_RST),
        .ASYNC(wptr_gray),
        .SYNC(rq2_wptr)
    );

    FIFO_MEM_CNTRL #(.DATA_WIDTH(DATA_WIDTH)) U4 (
        .W_CLK(W_CLK),
        .W_RST(W_RST),
        .W_INC(W_INC),
        .FULL(FULL),
        .WR_DATA(WR_DATA),
        .waddr(waddr),
        .raddr(raddr),
        .RD_DATA(RD_DATA)
    );
endmodule