module UART (
    input TX_CLK,
    input RX_CLK,
    input RST,
    input [7:0] TX_IN_P,
    input TX_IN_V,
    input RX_IN_S,
    input [5:0] Prescale,
    input PAR_EN,
    input PAR_TYP,
    output TX_OUT_S,
    output busy,
    output par_err,
    output stp_err,
    output [7:0] RX_OUT_P,
    output RX_OUT_V
);

    UART_TX I0(
        .CLK(TX_CLK),
        .RST(RST),
        .P_DATA(TX_IN_P),
        .Data_Valid(TX_IN_V),
        .PAR_EN(PAR_EN),
        .PAR_TYP(PAR_TYP),
        .TX_OUT(TX_OUT_S),
        .busy(busy)
    );

    UART_RX I1(
        .CLK(RX_CLK),
        .RST(RST),
        .RX_IN(RX_IN_S),
        .PAR_EN(PAR_EN),
        .PAR_TYP(PAR_TYP),
        .Prescale(Prescale),
        .data_valid(RX_OUT_V),
        .P_DATA(RX_OUT_P),
        .par_err(par_err),
        .stp_err(stp_err)
    );
endmodule