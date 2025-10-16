module SYS_TOP (
    input scan_clk,
    input scan_rst,
    input test_mode,
    input SE,
    input [3:0] SI,
    output [3:0] SO,
    input RST_N,
    input UART_CLK,
    input REF_CLK,
    input UART_RX_IN,
    output UART_TX_O,
    output parity_error,
    output framing_error
);

    wire SYNC_RST_ref, SYNC_RST_UART, scan_SYNC_RST_ref, scan_SYNC_RST_UART, RD_INC, RX_OUT_V, WR_INC, scan_ref_clk, scan_UART_clk;
    wire SYNC_RX_V, TX_CLK, RX_CLK, ALU_CLK, Gate_EN, OUT_VALID, clk_div_en, scan_TX_clk, scan_RX_clk, scan_rst_s;
    wire WrEn, Rd_En, Rd_Data_Valid, ALU_EN, FIFO_FULL, TX_IN_V, busy;
    wire [7:0] RX_OUT_P, SYNC_RX_OUT, REG0, REG1, REG2, REG3;
    wire [7:0] WrData, Rd_Data, WR_DATA, RD_DATA;
    wire [3:0] ALU_FUN, Address;
    wire [2:0] RX_ratio;
    wire [15:0] ALU_OUT;

    UART I0 (
        .TX_CLK(scan_TX_clk),
        .RX_CLK(scan_RX_clk),
        .RST(scan_SYNC_RST_UART),
        .TX_IN_P(RD_DATA),
        .TX_IN_V(!TX_IN_V),
        .RX_IN_S(UART_RX_IN),
        .Prescale(REG2[7:2]),
        .PAR_EN(REG2[0]),
        .PAR_TYP(REG2[1]),
        .TX_OUT_S(UART_TX_O),
        .busy(busy),
        .par_err(parity_error),
        .stp_err(framing_error),
        .RX_OUT_P(RX_OUT_P),
        .RX_OUT_V(RX_OUT_V)
    );

    SYS_CTRL #(.DATAWIDTH(8), .FUN_WIDTH(4), .DEPTH(16)) I1 (
        .ALU_OUT(ALU_OUT),
        .OUT_VALID(OUT_VALID),
        .RX_P_DATA(SYNC_RX_OUT),
        .RX_D_VLD(SYNC_RX_V),
        .Rd_Data(Rd_Data),
        .Rd_Data_Valid(Rd_Data_Valid),
        .CLK(scan_ref_clk),
        .RST(scan_SYNC_RST_ref),
        .FIFO_FULL(FIFO_FULL),
        .ALU_EN(ALU_EN),
        .Gate_EN(Gate_EN),
        .ALU_FUN(ALU_FUN),
        .Address(Address),
        .WrEn(WrEn),
        .Rd_En(Rd_En),
        .WrData(WrData),
        .TX_P_DATA(WR_DATA),
        .TX_D_VLD(WR_INC),
        .clk_div_en(clk_div_en)
    );

    RegFile #(.DATAWIDTH(8), .DEPTH(16)) I2 (
        .WrData(WrData),
        .Address(Address),
        .WrEn(WrEn),
        .RdEn(Rd_En),
        .CLK(scan_ref_clk),
        .RST(scan_SYNC_RST_ref),
        .RdData(Rd_Data),
        .RdData_Valid(Rd_Data_Valid),
        .REG0(REG0),
        .REG1(REG1),
        .REG2(REG2),
        .REG3(REG3)
    );

    ALU #(.DATAWIDTH(8), .FUN_WIDTH(4)) I3 (
        .A(REG0),
        .B(REG1),
        .ALU_FUN(ALU_FUN),
        .Enable(ALU_EN),
        .CLK(ALU_CLK),
        .RST(scan_SYNC_RST_ref),
        .ALU_OUT(ALU_OUT),
        .OUT_VALID(OUT_VALID)
    );

    ASYNC_FIFO #(.DATA_WIDTH(8)) I4 (
        .W_CLK(scan_ref_clk),
        .W_RST(scan_SYNC_RST_ref),
        .W_INC(WR_INC),
        .R_CLK(scan_TX_clk),
        .R_RST(scan_SYNC_RST_UART),
        .R_INC(RD_INC),
        .WR_DATA(WR_DATA),
        .RD_DATA(RD_DATA),
        .FULL(FIFO_FULL),
        .EMPTY(TX_IN_V)
    );

    CLK_GATE I5 (
        .CLK_EN(Gate_EN || test_mode),
        .CLK(scan_ref_clk),
        .GATED_CLK(ALU_CLK)
    );

    MUX_Prescale I6 (
        .Prescale(REG2[7:2]),
        .i_div_ratio(RX_ratio)
    );

    ClkDiv #(.RATIO_DIV(3)) I7 (
        .i_ref_clk(scan_UART_clk),
        .i_rst_n(scan_SYNC_RST_UART),
        .i_clk_en(clk_div_en),
        .i_div_ratio(RX_ratio),
        .o_div_clk(RX_CLK)
    );

    ClkDiv #(.RATIO_DIV(8)) I8 (
        .i_ref_clk(scan_UART_clk),
        .i_rst_n(scan_SYNC_RST_UART),
        .i_clk_en(clk_div_en),
        .i_div_ratio(REG3),
        .o_div_clk(TX_CLK)
    );

    DATA_SYNC #(.NUM_STAGES(2), .BUS_WIDTH(8)) I9 (
        .Unsync_bus(RX_OUT_P),
        .bus_enable(RX_OUT_V),
        .CLK(scan_ref_clk),
        .RST(scan_SYNC_RST_ref),
        .sync_bus(SYNC_RX_OUT),
        .enable_pulse(SYNC_RX_V)
    );

    PULSE_GEN I10 (
        .CLK(scan_TX_clk),
        .RST(scan_SYNC_RST_UART),
        .LVL_SIG(busy),
        .PULSE_SIG(RD_INC)
    );

    RST_SYNC #(.NUM_STAGES(2)) I11 (
        .CLK(scan_ref_clk),
        .RST(scan_rst_s),
        .SYNC_RST(SYNC_RST_ref)
    );

    RST_SYNC #(.NUM_STAGES(2)) I12 (
        .CLK(scan_UART_clk),
        .RST(scan_rst_s),
        .SYNC_RST(SYNC_RST_UART)
    );

    mux2X1 I13 (
        .IN_0(REF_CLK),
        .IN_1(scan_clk),
        .SEL(test_mode),
        .OUT(scan_ref_clk)
    );

    mux2X1 I14 (
        .IN_0(UART_CLK),
        .IN_1(scan_clk),
        .SEL(test_mode),
        .OUT(scan_UART_clk)
    );

    mux2X1 I15 (
        .IN_0(RST_N),
        .IN_1(scan_rst),
        .SEL(test_mode),
        .OUT(scan_rst_s)
    );

    mux2X1 I16 (
        .IN_0(RX_CLK),
        .IN_1(scan_clk),
        .SEL(test_mode),
        .OUT(scan_RX_clk)
    );

    mux2X1 I17 (
        .IN_0(TX_CLK),
        .IN_1(scan_clk),
        .SEL(test_mode),
        .OUT(scan_TX_clk)
    );

    mux2X1 I18 (
        .IN_0(SYNC_RST_ref),
        .IN_1(scan_rst),
        .SEL(test_mode),
        .OUT(scan_SYNC_RST_ref)
    );

    mux2X1 I19 (
        .IN_0(SYNC_RST_UART),
        .IN_1(scan_rst),
        .SEL(test_mode),
        .OUT(scan_SYNC_RST_UART)
    );

endmodule
