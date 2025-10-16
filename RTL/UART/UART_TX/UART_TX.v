module UART_TX (
    input CLK,
    input RST,
    input [7:0] P_DATA,
    input Data_Valid,
    input PAR_EN,
    input PAR_TYP,
    output TX_OUT,
    output busy
);

    wire ser_done;
    wire ser_en;
    wire ser_data;
    wire par_bit;
    wire [1:0] mux_sel;

    FSM_TX I0 (
        .CLK(CLK),
        .RST(RST),
        .Data_Valid(Data_Valid),
        .PAR_EN(PAR_EN),
        .ser_done(ser_done),
        .ser_en(ser_en),
        .mux_sel(mux_sel),
        .busy(busy)
    );

    serializer I1 (
        .CLK(CLK),
        .RST(RST),
        .P_DATA(P_DATA),
        .ser_en(ser_en),
        .busy(busy),
        .Data_Valid(Data_Valid),
        .ser_done(ser_done),
        .ser_data(ser_data)
    );

    Parity I2 (
        .CLK(CLK),
        .RST(RST),
        .P_DATA(P_DATA),
        .Data_Valid(Data_Valid),
        .PAR_TYP(PAR_TYP),
        .PAR_EN(PAR_EN),
        .busy(busy),
        .par_bit(par_bit)
    );

    MUX I3 (
        .mux_sel(mux_sel),
        .ser_data(ser_data),
        .par_bit(par_bit),
        .TX_OUT(TX_OUT)
    );
endmodule