module UART_RX (
    input CLK,
    input RST,
    input RX_IN,
    input PAR_EN,
    input PAR_TYP,
    input [5:0] Prescale,
    output data_valid,
    output par_err,
    output stp_err, 
    output [7:0] P_DATA
);

    wire [3:0] bit_cnt;
    wire strt_glitch, enable, par_chk_en, strt_chk_en;
    wire stp_chk_en, deser_en, sampled_bit;
    wire [4:0] edge_cnt;

    FSM_RX I0 (
        .CLK(CLK),
        .RST(RST),
        .RX_IN(RX_IN),
        .PAR_EN(PAR_EN),
        .bit_cnt(bit_cnt),
        .par_err(par_err),
        .strt_glitch(strt_glitch),
        .stp_err(stp_err),
        .Prescale(Prescale),
        .edge_cnt(edge_cnt),
        .enable(enable),
        .par_chk_en(par_chk_en),
        .strt_chk_en(strt_chk_en),
        .stp_chk_en(stp_chk_en),
        .deser_en(deser_en),
        .data_valid(data_valid)
    );

    data_sampling I1 (
        .CLK(CLK),
        .RST(RST),
        .RX_IN(RX_IN),
        .Prescale(Prescale),
        .enable(enable),
        .edge_cnt(edge_cnt),
        .sampled_bit(sampled_bit)
    );

    edge_bit_cnt I2 (
        .CLK(CLK),
        .RST(RST),
        .enable(enable),
        .PAR_EN(PAR_EN),
        .Prescale(Prescale),
        .bit_cnt(bit_cnt),
        .edge_cnt(edge_cnt)
    );

    Deserializer I3 (
        .CLK(CLK),
        .RST(RST),
        .sampled_bit(sampled_bit),
        .deser_en(deser_en),
        .Prescale(Prescale),
        .edge_cnt(edge_cnt),
        .P_DATA(P_DATA)
    );

    Parity_chk I4 (
        .par_chk_en(par_chk_en),
        .PAR_TYP(PAR_TYP),
        .sampled_bit(sampled_bit),
        .P_DATA(P_DATA),
        .par_err(par_err)
    );

    strt_chk I5 (
        .strt_chk_en(strt_chk_en),
        .sampled_bit(sampled_bit),
        .strt_glitch(strt_glitch)
    );

    stop_chk I6 (
        .stp_chk_en(stp_chk_en),
        .sampled_bit(sampled_bit),
        .stp_err(stp_err)
    );
endmodule