/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Tue Sep 30 22:40:55 2025
/////////////////////////////////////////////////////////////


module FSM_TX ( CLK, RST, Data_Valid, PAR_EN, ser_done, ser_en, mux_sel, busy
 );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, PAR_EN, ser_done;
  output ser_en, busy;
  wire   n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n1, n2, n3,
         n4, n5, n6;
  wire   [4:0] C_S;
  wire   [4:0] N_S;

  DFFRQX2M \C_S_reg[4]  ( .D(N_S[4]), .CK(CLK), .RN(RST), .Q(C_S[4]) );
  DFFRQX2M \C_S_reg[3]  ( .D(N_S[3]), .CK(CLK), .RN(RST), .Q(C_S[3]) );
  DFFRQX2M \C_S_reg[1]  ( .D(N_S[1]), .CK(CLK), .RN(RST), .Q(C_S[1]) );
  DFFRQX2M \C_S_reg[2]  ( .D(ser_en), .CK(CLK), .RN(RST), .Q(C_S[2]) );
  DFFSX1M \C_S_reg[0]  ( .D(N_S[0]), .CK(CLK), .SN(RST), .Q(C_S[0]), .QN(n3)
         );
  NAND2X2M U3 ( .A(n12), .B(n13), .Y(mux_sel[1]) );
  OAI32X1M U4 ( .A0(n4), .A1(mux_sel[1]), .A2(n2), .B0(Data_Valid), .B1(n16), 
        .Y(N_S[0]) );
  INVX2M U5 ( .A(n10), .Y(n2) );
  INVX2M U6 ( .A(n16), .Y(n4) );
  NOR2BX2M U7 ( .AN(Data_Valid), .B(n16), .Y(N_S[1]) );
  NOR3X2M U8 ( .A(C_S[3]), .B(C_S[4]), .C(C_S[0]), .Y(n7) );
  NOR2X2M U9 ( .A(C_S[4]), .B(C_S[3]), .Y(n17) );
  NAND4X2M U10 ( .A(n17), .B(C_S[2]), .C(n3), .D(n5), .Y(n12) );
  NAND4X2M U11 ( .A(C_S[3]), .B(n3), .C(n18), .D(n5), .Y(n13) );
  NOR2X2M U12 ( .A(C_S[4]), .B(C_S[2]), .Y(n18) );
  INVX2M U13 ( .A(C_S[1]), .Y(n5) );
  NAND2X2M U14 ( .A(n7), .B(n8), .Y(mux_sel[0]) );
  CLKXOR2X2M U15 ( .A(C_S[2]), .B(C_S[1]), .Y(n8) );
  AND2X2M U16 ( .A(n7), .B(n15), .Y(ser_en) );
  OAI32X1M U17 ( .A0(n6), .A1(ser_done), .A2(C_S[1]), .B0(C_S[2]), .B1(n5), 
        .Y(n15) );
  NAND2X2M U18 ( .A(n9), .B(n10), .Y(busy) );
  AOI31X2M U19 ( .A0(C_S[4]), .A1(n3), .A2(n11), .B0(mux_sel[1]), .Y(n9) );
  NOR3X2M U20 ( .A(C_S[1]), .B(C_S[3]), .C(C_S[2]), .Y(n11) );
  NAND4X2M U21 ( .A(n17), .B(C_S[1]), .C(n3), .D(n6), .Y(n10) );
  INVX2M U22 ( .A(C_S[2]), .Y(n6) );
  OAI31X1M U23 ( .A0(n1), .A1(PAR_EN), .A2(n12), .B0(n13), .Y(N_S[4]) );
  INVX2M U24 ( .A(ser_done), .Y(n1) );
  NAND4X2M U25 ( .A(C_S[0]), .B(n17), .C(n5), .D(n6), .Y(n16) );
  AND4X2M U26 ( .A(n14), .B(n7), .C(ser_done), .D(PAR_EN), .Y(N_S[3]) );
  NOR2X2M U27 ( .A(n6), .B(C_S[1]), .Y(n14) );
endmodule


module serializer ( CLK, RST, P_DATA, ser_en, busy, Data_Valid, ser_done, 
        ser_data );
  input [7:0] P_DATA;
  input CLK, RST, ser_en, busy, Data_Valid;
  output ser_done, ser_data;
  wire   N1, N2, N3, \counter[3] , N4, n3, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n1, n2, n4, n5, n6,
         n7;
  wire   [7:0] in_reg;

  DFFRQX2M \in_reg_reg[5]  ( .D(n29), .CK(CLK), .RN(RST), .Q(in_reg[5]) );
  DFFRQX2M \in_reg_reg[1]  ( .D(n33), .CK(CLK), .RN(RST), .Q(in_reg[1]) );
  DFFRQX2M \in_reg_reg[7]  ( .D(n27), .CK(CLK), .RN(RST), .Q(in_reg[7]) );
  DFFRQX2M \in_reg_reg[3]  ( .D(n31), .CK(CLK), .RN(RST), .Q(in_reg[3]) );
  DFFRQX2M \in_reg_reg[6]  ( .D(n28), .CK(CLK), .RN(RST), .Q(in_reg[6]) );
  DFFRQX2M \in_reg_reg[2]  ( .D(n32), .CK(CLK), .RN(RST), .Q(in_reg[2]) );
  DFFRQX2M \in_reg_reg[4]  ( .D(n30), .CK(CLK), .RN(RST), .Q(in_reg[4]) );
  DFFRX1M \in_reg_reg[0]  ( .D(n34), .CK(CLK), .RN(RST), .Q(in_reg[0]), .QN(n3) );
  DFFRQX2M ser_done_reg ( .D(n26), .CK(CLK), .RN(RST), .Q(ser_done) );
  DFFRQX2M \counter_reg[2]  ( .D(n35), .CK(CLK), .RN(RST), .Q(N3) );
  DFFRQX2M \counter_reg[3]  ( .D(n37), .CK(CLK), .RN(RST), .Q(\counter[3] ) );
  DFFRQX2M \counter_reg[1]  ( .D(n36), .CK(CLK), .RN(RST), .Q(N2) );
  DFFRQX2M \counter_reg[0]  ( .D(n38), .CK(CLK), .RN(RST), .Q(N1) );
  DFFRQX2M ser_data_reg ( .D(n25), .CK(CLK), .RN(RST), .Q(ser_data) );
  NAND2X2M U3 ( .A(n14), .B(n12), .Y(n18) );
  NAND2BX2M U4 ( .AN(n21), .B(n20), .Y(n12) );
  INVX2M U5 ( .A(n15), .Y(n4) );
  OA21X2M U6 ( .A0(n20), .A1(n21), .B0(n19), .Y(n14) );
  NOR2BX2M U7 ( .AN(Data_Valid), .B(busy), .Y(n15) );
  OAI21X2M U8 ( .A0(n18), .A1(n7), .B0(n13), .Y(n37) );
  NAND2BX2M U9 ( .AN(n23), .B(n4), .Y(n8) );
  NAND2X2M U10 ( .A(n12), .B(n13), .Y(n11) );
  NAND2X2M U11 ( .A(n23), .B(n4), .Y(n21) );
  AND2X2M U12 ( .A(n8), .B(n13), .Y(n19) );
  AND3X2M U13 ( .A(n22), .B(n7), .C(ser_en), .Y(n20) );
  OAI32X1M U14 ( .A0(n12), .A1(N2), .A2(n5), .B0(n17), .B1(n6), .Y(n36) );
  OAI221X1M U15 ( .A0(N1), .A1(n12), .B0(n5), .B1(n18), .C0(n19), .Y(n38) );
  OAI31X1M U16 ( .A0(n12), .A1(n5), .A2(n6), .B0(n16), .Y(n35) );
  OAI2BB1X2M U17 ( .A0N(n12), .A1N(n17), .B0(N3), .Y(n16) );
  OAI211X2M U18 ( .A0(n8), .A1(n3), .B0(n9), .C0(n10), .Y(n25) );
  NAND2X2M U19 ( .A(N4), .B(n11), .Y(n9) );
  NAND3BX2M U20 ( .AN(n11), .B(n8), .C(ser_data), .Y(n10) );
  MX2X2M U21 ( .A(n2), .B(n1), .S0(N3), .Y(N4) );
  NAND4X2M U22 ( .A(ser_en), .B(n5), .C(n24), .D(n6), .Y(n23) );
  NOR2X2M U23 ( .A(\counter[3] ), .B(N3), .Y(n24) );
  OR3X2M U24 ( .A(n22), .B(\counter[3] ), .C(n21), .Y(n13) );
  OA21X2M U25 ( .A0(N1), .A1(n12), .B0(n18), .Y(n17) );
  OAI2BB1X2M U26 ( .A0N(ser_done), .A1N(n14), .B0(n13), .Y(n26) );
  OAI2BB2X1M U27 ( .B0(n15), .B1(n3), .A0N(P_DATA[0]), .A1N(n15), .Y(n34) );
  NAND3X2M U28 ( .A(N2), .B(N1), .C(N3), .Y(n22) );
  MX4X1M U29 ( .A(in_reg[0]), .B(in_reg[1]), .C(in_reg[2]), .D(in_reg[3]), 
        .S0(N1), .S1(N2), .Y(n2) );
  MX4X1M U30 ( .A(in_reg[4]), .B(in_reg[5]), .C(in_reg[6]), .D(in_reg[7]), 
        .S0(N1), .S1(N2), .Y(n1) );
  INVX2M U31 ( .A(N1), .Y(n5) );
  INVX2M U32 ( .A(N2), .Y(n6) );
  INVX2M U33 ( .A(\counter[3] ), .Y(n7) );
  AO22X1M U34 ( .A0(P_DATA[1]), .A1(n15), .B0(in_reg[1]), .B1(n4), .Y(n33) );
  AO22X1M U35 ( .A0(P_DATA[2]), .A1(n15), .B0(in_reg[2]), .B1(n4), .Y(n32) );
  AO22X1M U36 ( .A0(P_DATA[3]), .A1(n15), .B0(in_reg[3]), .B1(n4), .Y(n31) );
  AO22X1M U37 ( .A0(P_DATA[4]), .A1(n15), .B0(in_reg[4]), .B1(n4), .Y(n30) );
  AO22X1M U38 ( .A0(P_DATA[5]), .A1(n15), .B0(in_reg[5]), .B1(n4), .Y(n29) );
  AO22X1M U39 ( .A0(P_DATA[6]), .A1(n15), .B0(in_reg[6]), .B1(n4), .Y(n28) );
  AO22X1M U40 ( .A0(P_DATA[7]), .A1(n15), .B0(in_reg[7]), .B1(n4), .Y(n27) );
endmodule


module Parity ( CLK, RST, P_DATA, Data_Valid, PAR_TYP, PAR_EN, busy, par_bit
 );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_TYP, PAR_EN, busy;
  output par_bit;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16
;
  wire   [7:0] in_reg;

  DFFRQX2M \in_reg_reg[1]  ( .D(n10), .CK(CLK), .RN(RST), .Q(in_reg[1]) );
  DFFRQX2M \in_reg_reg[0]  ( .D(n9), .CK(CLK), .RN(RST), .Q(in_reg[0]) );
  DFFRQX2M \in_reg_reg[2]  ( .D(n11), .CK(CLK), .RN(RST), .Q(in_reg[2]) );
  DFFRQX2M \in_reg_reg[3]  ( .D(n12), .CK(CLK), .RN(RST), .Q(in_reg[3]) );
  DFFRQX2M \in_reg_reg[5]  ( .D(n14), .CK(CLK), .RN(RST), .Q(in_reg[5]) );
  DFFRQX2M \in_reg_reg[4]  ( .D(n13), .CK(CLK), .RN(RST), .Q(in_reg[4]) );
  DFFRQX2M \in_reg_reg[6]  ( .D(n15), .CK(CLK), .RN(RST), .Q(in_reg[6]) );
  DFFRQX2M \in_reg_reg[7]  ( .D(n16), .CK(CLK), .RN(RST), .Q(in_reg[7]) );
  DFFRQX2M par_bit_reg ( .D(n8), .CK(CLK), .RN(RST), .Q(par_bit) );
  NOR2BX2M U3 ( .AN(Data_Valid), .B(busy), .Y(n3) );
  XOR3XLM U4 ( .A(in_reg[5]), .B(in_reg[4]), .C(n7), .Y(n4) );
  CLKXOR2X2M U5 ( .A(in_reg[7]), .B(in_reg[6]), .Y(n7) );
  OAI2BB2X1M U6 ( .B0(n1), .B1(n2), .A0N(par_bit), .A1N(n2), .Y(n8) );
  XOR3XLM U7 ( .A(n4), .B(PAR_TYP), .C(n5), .Y(n1) );
  NAND2BX2M U8 ( .AN(n3), .B(PAR_EN), .Y(n2) );
  XOR3XLM U9 ( .A(in_reg[1]), .B(in_reg[0]), .C(n6), .Y(n5) );
  AO2B2X2M U10 ( .B0(P_DATA[0]), .B1(n3), .A0(in_reg[0]), .A1N(n3), .Y(n9) );
  AO2B2X2M U11 ( .B0(P_DATA[1]), .B1(n3), .A0(in_reg[1]), .A1N(n3), .Y(n10) );
  AO2B2X2M U12 ( .B0(P_DATA[2]), .B1(n3), .A0(in_reg[2]), .A1N(n3), .Y(n11) );
  AO2B2X2M U13 ( .B0(P_DATA[3]), .B1(n3), .A0(in_reg[3]), .A1N(n3), .Y(n12) );
  AO2B2X2M U14 ( .B0(P_DATA[4]), .B1(n3), .A0(in_reg[4]), .A1N(n3), .Y(n13) );
  AO2B2X2M U15 ( .B0(P_DATA[5]), .B1(n3), .A0(in_reg[5]), .A1N(n3), .Y(n14) );
  AO2B2X2M U16 ( .B0(P_DATA[6]), .B1(n3), .A0(in_reg[6]), .A1N(n3), .Y(n15) );
  AO2B2X2M U17 ( .B0(P_DATA[7]), .B1(n3), .A0(in_reg[7]), .A1N(n3), .Y(n16) );
  XNOR2X2M U18 ( .A(in_reg[2]), .B(in_reg[3]), .Y(n6) );
endmodule


module MUX ( mux_sel, ser_data, par_bit, TX_OUT );
  input [1:0] mux_sel;
  input ser_data, par_bit;
  output TX_OUT;
  wire   n2, n3, n1;

  OAI21X4M U3 ( .A0(n2), .A1(n1), .B0(n3), .Y(TX_OUT) );
  NAND3X2M U4 ( .A(mux_sel[1]), .B(n1), .C(ser_data), .Y(n3) );
  INVX2M U5 ( .A(mux_sel[0]), .Y(n1) );
  NOR2BX2M U6 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
endmodule


module UART_TX ( CLK, RST, P_DATA, Data_Valid, PAR_EN, PAR_TYP, TX_OUT, busy
 );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, PAR_EN, PAR_TYP;
  output TX_OUT, busy;
  wire   ser_done, ser_en, ser_data, par_bit, n1, n2;
  wire   [1:0] mux_sel;

  FSM_TX I0 ( .CLK(CLK), .RST(n1), .Data_Valid(Data_Valid), .PAR_EN(PAR_EN), 
        .ser_done(ser_done), .ser_en(ser_en), .mux_sel(mux_sel), .busy(busy)
         );
  serializer I1 ( .CLK(CLK), .RST(n1), .P_DATA(P_DATA), .ser_en(ser_en), 
        .busy(busy), .Data_Valid(Data_Valid), .ser_done(ser_done), .ser_data(
        ser_data) );
  Parity I2 ( .CLK(CLK), .RST(n1), .P_DATA(P_DATA), .Data_Valid(Data_Valid), 
        .PAR_TYP(PAR_TYP), .PAR_EN(PAR_EN), .busy(busy), .par_bit(par_bit) );
  MUX I3 ( .mux_sel(mux_sel), .ser_data(ser_data), .par_bit(par_bit), .TX_OUT(
        TX_OUT) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module FSM_RX ( CLK, RST, RX_IN, PAR_EN, bit_cnt, par_err, strt_glitch, 
        stp_err, Prescale, edge_cnt, enable, par_chk_en, strt_chk_en, 
        stp_chk_en, deser_en, data_valid );
  input [3:0] bit_cnt;
  input [5:0] Prescale;
  input [4:0] edge_cnt;
  input CLK, RST, RX_IN, PAR_EN, par_err, strt_glitch, stp_err;
  output enable, par_chk_en, strt_chk_en, stp_chk_en, deser_en, data_valid;
  wire   N175, N176, N177, N178, N179, N180, N182, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n71, n72, n73, n74, \r111/EQ , \r111/B[1] , \r111/B[2] ,
         \r111/B[3] , \r111/B[4] , \r111/B[5] , \r111/B[9] , \r112/carry[2] ,
         \r112/carry[3] , \r112/carry[4] , \r112/carry[5] , n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n34, n35,
         n36, n37, n38, n39, n40;
  wire   [4:0] C_S;
  wire   [4:0] N_S;

  DFFRQX2M \C_S_reg[1]  ( .D(N_S[1]), .CK(CLK), .RN(RST), .Q(C_S[1]) );
  DFFRQX2M \C_S_reg[2]  ( .D(N_S[2]), .CK(CLK), .RN(RST), .Q(C_S[2]) );
  DFFRQX2M \C_S_reg[4]  ( .D(N_S[4]), .CK(CLK), .RN(RST), .Q(C_S[4]) );
  DFFRQX2M \C_S_reg[3]  ( .D(N_S[3]), .CK(CLK), .RN(RST), .Q(C_S[3]) );
  DFFSX1M \C_S_reg[0]  ( .D(N_S[0]), .CK(CLK), .SN(RST), .Q(C_S[0]), .QN(n36)
         );
  NOR2X2M U3 ( .A(Prescale[5]), .B(\r112/carry[5] ), .Y(n1) );
  AND2X2M U4 ( .A(n58), .B(stp_chk_en), .Y(data_valid) );
  NOR2X2M U5 ( .A(n26), .B(n30), .Y(n57) );
  INVX2M U6 ( .A(strt_chk_en), .Y(n29) );
  INVX2M U7 ( .A(\r111/EQ ), .Y(n30) );
  NOR2X2M U8 ( .A(n30), .B(stp_err), .Y(n58) );
  INVX2M U9 ( .A(N182), .Y(n27) );
  NOR2X2M U10 ( .A(n27), .B(n59), .Y(stp_chk_en) );
  INVX2M U11 ( .A(N178), .Y(n16) );
  INVX2M U12 ( .A(N177), .Y(n15) );
  AOI21X2M U13 ( .A0(\r111/EQ ), .A1(RX_IN), .B0(n57), .Y(n63) );
  NAND3XLM U14 ( .A(n40), .B(n26), .C(\r111/EQ ), .Y(n62) );
  OAI21XLM U15 ( .A0(\r111/EQ ), .A1(n56), .B0(n52), .Y(N_S[1]) );
  OAI221X1M U16 ( .A0(n68), .A1(n40), .B0(n29), .B1(n28), .C0(n69), .Y(N_S[0])
         );
  INVX2M U17 ( .A(strt_glitch), .Y(n28) );
  AOI31XLM U18 ( .A0(n34), .A1(\r111/EQ ), .A2(par_err), .B0(n70), .Y(n69) );
  OAI32X1M U19 ( .A0(n71), .A1(n34), .A2(n37), .B0(n63), .B1(n59), .Y(n70) );
  AOI2BB2XLM U20 ( .B0(n40), .B1(n37), .A0N(n59), .A1N(n62), .Y(n52) );
  NAND3X2M U21 ( .A(n52), .B(n53), .C(n54), .Y(enable) );
  OAI31X1M U22 ( .A0(n25), .A1(n30), .A2(n27), .B0(n34), .Y(n53) );
  AOI211X2M U23 ( .A0(n32), .A1(n55), .B0(deser_en), .C0(n35), .Y(n54) );
  INVX2M U24 ( .A(n56), .Y(n35) );
  OAI2BB1X2M U25 ( .A0N(n60), .A1N(deser_en), .B0(n61), .Y(N_S[4]) );
  AOI33XLM U26 ( .A0(n32), .A1(n62), .A2(n63), .B0(\r111/EQ ), .B1(n25), .B2(
        n34), .Y(n61) );
  INVX2M U27 ( .A(RX_IN), .Y(n40) );
  OAI21X2M U28 ( .A0(n57), .A1(n58), .B0(N182), .Y(n55) );
  OAI32X1M U29 ( .A0(n64), .A1(n31), .A2(n60), .B0(strt_glitch), .B1(n29), .Y(
        N_S[2]) );
  INVX2M U30 ( .A(n65), .Y(n31) );
  NOR2X2M U31 ( .A(n30), .B(n56), .Y(strt_chk_en) );
  INVX2M U32 ( .A(stp_err), .Y(n26) );
  INVX2M U33 ( .A(par_err), .Y(n25) );
  OAI22XLM U34 ( .A0(n64), .A1(n65), .B0(\r111/EQ ), .B1(n51), .Y(N_S[3]) );
  NAND3X2M U35 ( .A(n56), .B(n64), .C(n59), .Y(n71) );
  INVX2M U36 ( .A(n51), .Y(n34) );
  INVX2M U37 ( .A(n59), .Y(n32) );
  INVX2M U38 ( .A(n64), .Y(deser_en) );
  INVX2M U39 ( .A(n68), .Y(n37) );
  OR2X2M U40 ( .A(Prescale[1]), .B(Prescale[0]), .Y(n2) );
  INVX2M U41 ( .A(edge_cnt[4]), .Y(n14) );
  INVX2M U42 ( .A(edge_cnt[3]), .Y(n13) );
  INVX2M U43 ( .A(edge_cnt[2]), .Y(n12) );
  NOR2X2M U44 ( .A(n27), .B(n51), .Y(par_chk_en) );
  NOR2X2M U45 ( .A(C_S[4]), .B(C_S[2]), .Y(n74) );
  NAND4X2M U46 ( .A(C_S[4]), .B(n36), .C(n72), .D(n38), .Y(n59) );
  NOR2X2M U47 ( .A(C_S[3]), .B(C_S[2]), .Y(n72) );
  NAND4X2M U48 ( .A(C_S[3]), .B(n74), .C(n36), .D(n38), .Y(n51) );
  INVX2M U49 ( .A(C_S[1]), .Y(n38) );
  AND3XLM U50 ( .A(bit_cnt[3]), .B(\r111/EQ ), .C(n67), .Y(n66) );
  NOR3X2M U51 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n67) );
  NOR2BX2M U52 ( .AN(n66), .B(PAR_EN), .Y(n60) );
  NAND2X2M U53 ( .A(PAR_EN), .B(n66), .Y(n65) );
  NAND4X2M U54 ( .A(C_S[1]), .B(n74), .C(n36), .D(n39), .Y(n56) );
  NAND4X2M U55 ( .A(C_S[0]), .B(n74), .C(n38), .D(n39), .Y(n68) );
  NAND4X2M U56 ( .A(C_S[2]), .B(n36), .C(n73), .D(n38), .Y(n64) );
  NOR2X2M U57 ( .A(C_S[4]), .B(C_S[3]), .Y(n73) );
  INVX2M U58 ( .A(C_S[3]), .Y(n39) );
  XNOR2X1M U59 ( .A(\r112/carry[5] ), .B(Prescale[5]), .Y(N180) );
  OR2X1M U60 ( .A(Prescale[4]), .B(\r112/carry[4] ), .Y(\r112/carry[5] ) );
  XNOR2X1M U61 ( .A(\r112/carry[4] ), .B(Prescale[4]), .Y(N179) );
  OR2X1M U62 ( .A(Prescale[3]), .B(\r112/carry[3] ), .Y(\r112/carry[4] ) );
  XNOR2X1M U63 ( .A(\r112/carry[3] ), .B(Prescale[3]), .Y(N178) );
  OR2X1M U64 ( .A(Prescale[2]), .B(\r112/carry[2] ), .Y(\r112/carry[3] ) );
  XNOR2X1M U65 ( .A(\r112/carry[2] ), .B(Prescale[2]), .Y(N177) );
  AND2X1M U66 ( .A(Prescale[0]), .B(Prescale[1]), .Y(\r112/carry[2] ) );
  CLKXOR2X2M U67 ( .A(Prescale[1]), .B(Prescale[0]), .Y(N176) );
  CLKINVX1M U68 ( .A(Prescale[0]), .Y(N175) );
  OAI2BB1X1M U69 ( .A0N(Prescale[0]), .A1N(Prescale[1]), .B0(n2), .Y(
        \r111/B[1] ) );
  OR2X1M U70 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U71 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(\r111/B[2] ) );
  OR2X1M U72 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U73 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(\r111/B[3] ) );
  OR2X1M U74 ( .A(n4), .B(Prescale[4]), .Y(n5) );
  OAI2BB1X1M U75 ( .A0N(n4), .A1N(Prescale[4]), .B0(n5), .Y(\r111/B[4] ) );
  NOR2X1M U76 ( .A(n5), .B(Prescale[5]), .Y(\r111/B[9] ) );
  AO21XLM U77 ( .A0(n5), .A1(Prescale[5]), .B0(\r111/B[9] ), .Y(\r111/B[5] )
         );
  NAND2BX1M U78 ( .AN(N175), .B(edge_cnt[0]), .Y(n7) );
  AOI2BB1X1M U79 ( .A0N(n7), .A1N(N176), .B0(edge_cnt[1]), .Y(n6) );
  AOI221XLM U80 ( .A0(N177), .A1(n12), .B0(N176), .B1(n7), .C0(n6), .Y(n8) );
  AOI221XLM U81 ( .A0(edge_cnt[3]), .A1(n16), .B0(edge_cnt[2]), .B1(n15), .C0(
        n8), .Y(n9) );
  AOI221XLM U82 ( .A0(N179), .A1(n14), .B0(N178), .B1(n13), .C0(n9), .Y(n10)
         );
  AOI2B1X1M U83 ( .A1N(N179), .A0(edge_cnt[4]), .B0(n10), .Y(n11) );
  NOR3X1M U84 ( .A(n11), .B(n1), .C(N180), .Y(N182) );
  NOR2BX1M U85 ( .AN(edge_cnt[0]), .B(N175), .Y(n17) );
  OAI2B2X1M U86 ( .A1N(\r111/B[1] ), .A0(n17), .B0(edge_cnt[1]), .B1(n17), .Y(
        n20) );
  NOR2BX1M U87 ( .AN(N175), .B(edge_cnt[0]), .Y(n18) );
  OAI2B2X1M U88 ( .A1N(edge_cnt[1]), .A0(n18), .B0(\r111/B[1] ), .B1(n18), .Y(
        n19) );
  NAND4BBX1M U89 ( .AN(\r111/B[9] ), .BN(\r111/B[5] ), .C(n20), .D(n19), .Y(
        n24) );
  CLKXOR2X2M U90 ( .A(\r111/B[4] ), .B(edge_cnt[4]), .Y(n23) );
  CLKXOR2X2M U91 ( .A(\r111/B[2] ), .B(edge_cnt[2]), .Y(n22) );
  CLKXOR2X2M U92 ( .A(\r111/B[3] ), .B(edge_cnt[3]), .Y(n21) );
  NOR4X1M U93 ( .A(n24), .B(n23), .C(n22), .D(n21), .Y(\r111/EQ ) );
endmodule


module data_sampling ( CLK, RST, RX_IN, Prescale, enable, edge_cnt, 
        sampled_bit );
  input [5:0] Prescale;
  input [4:0] edge_cnt;
  input CLK, RST, RX_IN, enable;
  output sampled_bit;
  wire   N3, N4, N5, N6, N7, N8, N10, N13, N14, N15, N16, N17, N18, N31, n12,
         n13, n14, n15, n16, n17, n18, n19, \add_27/carry[4] ,
         \add_27/carry[3] , \add_27/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40;
  wire   [4:0] mid;
  wire   [2:0] int;

  DFFRQX2M \int_reg[2]  ( .D(n19), .CK(CLK), .RN(RST), .Q(int[2]) );
  DFFRQX2M \int_reg[1]  ( .D(n18), .CK(CLK), .RN(RST), .Q(int[1]) );
  DFFRQX2M \int_reg[0]  ( .D(n17), .CK(CLK), .RN(RST), .Q(int[0]) );
  DFFRQX2M sampled_bit_reg ( .D(N31), .CK(CLK), .RN(RST), .Q(sampled_bit) );
  ADDHX1M U3 ( .A(mid[2]), .B(\add_27/carry[2] ), .CO(\add_27/carry[3] ), .S(
        N14) );
  NAND2X2M U4 ( .A(enable), .B(N8), .Y(n12) );
  INVX2M U5 ( .A(RX_IN), .Y(n40) );
  OR2X2M U6 ( .A(mid[1]), .B(mid[0]), .Y(n5) );
  ADDHX1M U7 ( .A(mid[3]), .B(\add_27/carry[3] ), .CO(\add_27/carry[4] ), .S(
        N15) );
  ADDHX1M U8 ( .A(mid[1]), .B(mid[0]), .CO(\add_27/carry[2] ), .S(N13) );
  ADDHX1M U9 ( .A(mid[4]), .B(\add_27/carry[4] ), .CO(N17), .S(N16) );
  NAND2X2M U10 ( .A(N10), .B(enable), .Y(n14) );
  OAI2BB2X1M U11 ( .B0(n12), .B1(n40), .A0N(n12), .A1N(int[0]), .Y(n17) );
  OAI2BB2X1M U12 ( .B0(n40), .B1(n15), .A0N(n15), .A1N(int[2]), .Y(n19) );
  NAND4BX1M U13 ( .AN(N8), .B(N18), .C(enable), .D(n14), .Y(n15) );
  OAI2BB2X1M U14 ( .B0(n40), .B1(n13), .A0N(n13), .A1N(int[1]), .Y(n18) );
  NAND2BX2M U15 ( .AN(n14), .B(n12), .Y(n13) );
  OAI2BB1X2M U16 ( .A0N(int[0]), .A1N(int[1]), .B0(n16), .Y(N31) );
  OAI21X2M U17 ( .A0(int[0]), .A1(int[1]), .B0(int[2]), .Y(n16) );
  INVX2M U18 ( .A(Prescale[3]), .Y(n4) );
  CLKINVX1M U19 ( .A(Prescale[1]), .Y(mid[0]) );
  NOR2X1M U20 ( .A(Prescale[2]), .B(Prescale[1]), .Y(n1) );
  AO21XLM U21 ( .A0(Prescale[1]), .A1(Prescale[2]), .B0(n1), .Y(mid[1]) );
  CLKNAND2X2M U22 ( .A(n1), .B(n4), .Y(n2) );
  OAI21X1M U23 ( .A0(n1), .A1(n4), .B0(n2), .Y(mid[2]) );
  XNOR2X1M U24 ( .A(Prescale[4]), .B(n2), .Y(mid[3]) );
  NOR2X1M U25 ( .A(Prescale[4]), .B(n2), .Y(n3) );
  CLKXOR2X2M U26 ( .A(Prescale[5]), .B(n3), .Y(mid[4]) );
  OAI2BB1X1M U27 ( .A0N(mid[0]), .A1N(mid[1]), .B0(n5), .Y(N3) );
  OR2X1M U28 ( .A(n5), .B(mid[2]), .Y(n6) );
  OAI2BB1X1M U29 ( .A0N(n5), .A1N(mid[2]), .B0(n6), .Y(N4) );
  XNOR2X1M U30 ( .A(mid[3]), .B(n6), .Y(N5) );
  NOR3X1M U31 ( .A(mid[3]), .B(mid[4]), .C(n6), .Y(N7) );
  OAI21X1M U32 ( .A0(mid[3]), .A1(n6), .B0(mid[4]), .Y(n7) );
  NAND2BX1M U33 ( .AN(N7), .B(n7), .Y(N6) );
  NOR2BX1M U34 ( .AN(Prescale[1]), .B(edge_cnt[0]), .Y(n8) );
  OAI2B2X1M U35 ( .A1N(edge_cnt[1]), .A0(n8), .B0(N3), .B1(n8), .Y(n11) );
  NOR2BX1M U36 ( .AN(edge_cnt[0]), .B(Prescale[1]), .Y(n9) );
  OAI2B2X1M U37 ( .A1N(N3), .A0(n9), .B0(edge_cnt[1]), .B1(n9), .Y(n10) );
  NAND3BX1M U38 ( .AN(N7), .B(n11), .C(n10), .Y(n23) );
  CLKXOR2X2M U39 ( .A(N6), .B(edge_cnt[4]), .Y(n22) );
  CLKXOR2X2M U40 ( .A(N4), .B(edge_cnt[2]), .Y(n21) );
  CLKXOR2X2M U41 ( .A(N5), .B(edge_cnt[3]), .Y(n20) );
  NOR4X1M U42 ( .A(n23), .B(n22), .C(n21), .D(n20), .Y(N8) );
  CLKXOR2X2M U43 ( .A(mid[2]), .B(edge_cnt[2]), .Y(n31) );
  NOR2BX1M U44 ( .AN(mid[0]), .B(edge_cnt[0]), .Y(n24) );
  OAI2B2X1M U45 ( .A1N(edge_cnt[1]), .A0(n24), .B0(mid[1]), .B1(n24), .Y(n27)
         );
  NOR2BX1M U46 ( .AN(edge_cnt[0]), .B(mid[0]), .Y(n25) );
  OAI2B2X1M U47 ( .A1N(mid[1]), .A0(n25), .B0(edge_cnt[1]), .B1(n25), .Y(n26)
         );
  CLKNAND2X2M U48 ( .A(n27), .B(n26), .Y(n30) );
  CLKXOR2X2M U49 ( .A(mid[3]), .B(edge_cnt[3]), .Y(n29) );
  CLKXOR2X2M U50 ( .A(mid[4]), .B(edge_cnt[4]), .Y(n28) );
  NOR4X1M U51 ( .A(n31), .B(n30), .C(n29), .D(n28), .Y(N10) );
  NOR2BX1M U52 ( .AN(Prescale[1]), .B(edge_cnt[0]), .Y(n32) );
  OAI2B2X1M U53 ( .A1N(edge_cnt[1]), .A0(n32), .B0(N13), .B1(n32), .Y(n35) );
  NOR2BX1M U54 ( .AN(edge_cnt[0]), .B(Prescale[1]), .Y(n33) );
  OAI2B2X1M U55 ( .A1N(N13), .A0(n33), .B0(edge_cnt[1]), .B1(n33), .Y(n34) );
  NAND3BX1M U56 ( .AN(N17), .B(n35), .C(n34), .Y(n39) );
  CLKXOR2X2M U57 ( .A(N16), .B(edge_cnt[4]), .Y(n38) );
  CLKXOR2X2M U58 ( .A(N14), .B(edge_cnt[2]), .Y(n37) );
  CLKXOR2X2M U59 ( .A(N15), .B(edge_cnt[3]), .Y(n36) );
  NOR4X1M U60 ( .A(n39), .B(n38), .C(n37), .D(n36), .Y(N18) );
endmodule


module edge_bit_cnt ( CLK, RST, enable, PAR_EN, Prescale, bit_cnt, edge_cnt );
  input [5:0] Prescale;
  output [3:0] bit_cnt;
  output [4:0] edge_cnt;
  input CLK, RST, enable, PAR_EN;
  wire   N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N17, N28, N29, N30, N31,
         N32, N38, N39, N40, N41, N42, n10, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, \add_31/carry[4] , \add_31/carry[3] ,
         \add_31/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n11, n12, n13,
         n14, n15, n16, n17, n18, n32, n33, n34, n35, n36, n37;
  assign N13 = PAR_EN;

  DFFRX1M \bit_cnt_reg[3]  ( .D(n31), .CK(CLK), .RN(RST), .Q(bit_cnt[3]), .QN(
        n10) );
  DFFRQX2M \bit_cnt_reg[1]  ( .D(n29), .CK(CLK), .RN(RST), .Q(bit_cnt[1]) );
  DFFRQX2M \bit_cnt_reg[0]  ( .D(n30), .CK(CLK), .RN(RST), .Q(bit_cnt[0]) );
  DFFRQX2M \edge_cnt_reg[4]  ( .D(N42), .CK(CLK), .RN(RST), .Q(edge_cnt[4]) );
  DFFRQX2M \edge_cnt_reg[3]  ( .D(N41), .CK(CLK), .RN(RST), .Q(edge_cnt[3]) );
  DFFRQX2M \edge_cnt_reg[0]  ( .D(N38), .CK(CLK), .RN(RST), .Q(edge_cnt[0]) );
  DFFRQX2M \edge_cnt_reg[1]  ( .D(N39), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  DFFRQX2M \edge_cnt_reg[2]  ( .D(N40), .CK(CLK), .RN(RST), .Q(edge_cnt[2]) );
  DFFRX1M \bit_cnt_reg[2]  ( .D(n28), .CK(CLK), .RN(RST), .Q(bit_cnt[2]), .QN(
        n17) );
  INVX2M U3 ( .A(enable), .Y(n33) );
  INVX2M U4 ( .A(n24), .Y(n18) );
  NOR2X2M U5 ( .A(n33), .B(N11), .Y(n25) );
  NOR3X2M U6 ( .A(n33), .B(N17), .C(n34), .Y(n24) );
  NOR2X2M U7 ( .A(n33), .B(N17), .Y(n21) );
  AND2X2M U8 ( .A(N29), .B(n25), .Y(N39) );
  AND2X2M U9 ( .A(N30), .B(n25), .Y(N40) );
  AND2X2M U10 ( .A(N31), .B(n25), .Y(N41) );
  OAI21XLM U11 ( .A0(N17), .A1(n20), .B0(N11), .Y(n22) );
  INVXLM U12 ( .A(N11), .Y(n34) );
  NOR2X2M U13 ( .A(n36), .B(n37), .Y(n20) );
  OAI32X1M U14 ( .A0(n18), .A1(bit_cnt[1]), .A2(n37), .B0(n23), .B1(n36), .Y(
        n29) );
  AOI21X2M U15 ( .A0(n24), .A1(n37), .B0(n25), .Y(n23) );
  OAI32X1M U16 ( .A0(n26), .A1(n34), .A2(n17), .B0(n27), .B1(n10), .Y(n31) );
  AOI22X1M U17 ( .A0(n21), .A1(n17), .B0(enable), .B1(n22), .Y(n27) );
  NAND3X2M U18 ( .A(n21), .B(n10), .C(n20), .Y(n26) );
  OAI31X1M U19 ( .A0(n17), .A1(n35), .A2(n33), .B0(n19), .Y(n28) );
  INVX2M U20 ( .A(n22), .Y(n35) );
  NAND4XLM U21 ( .A(N11), .B(n20), .C(n21), .D(n17), .Y(n19) );
  OAI22X1M U22 ( .A0(n37), .A1(n32), .B0(bit_cnt[0]), .B1(n18), .Y(n30) );
  INVX2M U23 ( .A(n25), .Y(n32) );
  AND2X2M U24 ( .A(N32), .B(n25), .Y(N42) );
  AND2X2M U25 ( .A(N28), .B(n25), .Y(N38) );
  INVX2M U26 ( .A(bit_cnt[0]), .Y(n37) );
  INVX2M U27 ( .A(bit_cnt[1]), .Y(n36) );
  ADDHX1M U28 ( .A(edge_cnt[2]), .B(\add_31/carry[2] ), .CO(\add_31/carry[3] ), 
        .S(N30) );
  ADDHX1M U29 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_31/carry[2] ), .S(
        N29) );
  ADDHX1M U30 ( .A(edge_cnt[3]), .B(\add_31/carry[3] ), .CO(\add_31/carry[4] ), 
        .S(N31) );
  OR2X2M U31 ( .A(Prescale[1]), .B(Prescale[0]), .Y(n1) );
  CLKINVX1M U32 ( .A(Prescale[0]), .Y(N4) );
  OAI2BB1X1M U33 ( .A0N(Prescale[0]), .A1N(Prescale[1]), .B0(n1), .Y(N5) );
  OR2X1M U34 ( .A(n1), .B(Prescale[2]), .Y(n2) );
  OAI2BB1X1M U35 ( .A0N(n1), .A1N(Prescale[2]), .B0(n2), .Y(N6) );
  OR2X1M U36 ( .A(n2), .B(Prescale[3]), .Y(n3) );
  OAI2BB1X1M U37 ( .A0N(n2), .A1N(Prescale[3]), .B0(n3), .Y(N7) );
  OR2X1M U38 ( .A(n3), .B(Prescale[4]), .Y(n4) );
  OAI2BB1X1M U39 ( .A0N(n3), .A1N(Prescale[4]), .B0(n4), .Y(N8) );
  NOR2X1M U40 ( .A(n4), .B(Prescale[5]), .Y(N10) );
  AO21XLM U41 ( .A0(n4), .A1(Prescale[5]), .B0(N10), .Y(N9) );
  CLKINVX1M U42 ( .A(N13), .Y(N12) );
  CLKINVX1M U43 ( .A(edge_cnt[0]), .Y(N28) );
  CLKXOR2X2M U44 ( .A(\add_31/carry[4] ), .B(edge_cnt[4]), .Y(N32) );
  NOR2BX1M U45 ( .AN(edge_cnt[0]), .B(N4), .Y(n5) );
  OAI2B2X1M U46 ( .A1N(N5), .A0(n5), .B0(edge_cnt[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U47 ( .AN(N4), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U48 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N5), .B1(n6), .Y(n7) );
  NAND4BBX1M U49 ( .AN(N10), .BN(N9), .C(n8), .D(n7), .Y(n13) );
  CLKXOR2X2M U50 ( .A(N8), .B(edge_cnt[4]), .Y(n12) );
  CLKXOR2X2M U51 ( .A(N6), .B(edge_cnt[2]), .Y(n11) );
  CLKXOR2X2M U52 ( .A(N7), .B(edge_cnt[3]), .Y(n9) );
  NOR4X1M U53 ( .A(n13), .B(n12), .C(n11), .D(n9), .Y(N11) );
  CLKNAND2X2M U54 ( .A(n17), .B(bit_cnt[3]), .Y(n16) );
  CLKXOR2X2M U55 ( .A(N13), .B(bit_cnt[1]), .Y(n15) );
  CLKXOR2X2M U56 ( .A(N12), .B(bit_cnt[0]), .Y(n14) );
  NOR3X1M U57 ( .A(n14), .B(n16), .C(n15), .Y(N17) );
endmodule


module Deserializer ( CLK, RST, sampled_bit, deser_en, Prescale, edge_cnt, 
        P_DATA );
  input [5:0] Prescale;
  input [4:0] edge_cnt;
  output [7:0] P_DATA;
  input CLK, RST, sampled_bit, deser_en;
  wire   N1, N2, N3, N4, N5, N6, N7, N8, n1, n10, n11, n12, n13, n14, n15, n16,
         n17, n2, n3, n4, n5, n6, n7, n8, n9, n18, n19, n20, n21, n22, n23,
         n24, n25, n26, n27, n28, n29;

  DFFRQX2M \P_DATA_reg[0]  ( .D(n10), .CK(CLK), .RN(RST), .Q(P_DATA[0]) );
  DFFRQX2M \P_DATA_reg[5]  ( .D(n15), .CK(CLK), .RN(RST), .Q(P_DATA[5]) );
  DFFRQX2M \P_DATA_reg[1]  ( .D(n11), .CK(CLK), .RN(RST), .Q(P_DATA[1]) );
  DFFRQX2M \P_DATA_reg[4]  ( .D(n14), .CK(CLK), .RN(RST), .Q(P_DATA[4]) );
  DFFRQX2M \P_DATA_reg[7]  ( .D(n17), .CK(CLK), .RN(RST), .Q(P_DATA[7]) );
  DFFRQX2M \P_DATA_reg[3]  ( .D(n13), .CK(CLK), .RN(RST), .Q(P_DATA[3]) );
  DFFRQX2M \P_DATA_reg[6]  ( .D(n16), .CK(CLK), .RN(RST), .Q(P_DATA[6]) );
  DFFRQX2M \P_DATA_reg[2]  ( .D(n12), .CK(CLK), .RN(RST), .Q(P_DATA[2]) );
  OAI22X1M U3 ( .A0(n29), .A1(n28), .B0(n1), .B1(n27), .Y(n11) );
  OAI22X1M U4 ( .A0(n29), .A1(n27), .B0(n1), .B1(n26), .Y(n12) );
  OAI22X1M U5 ( .A0(n29), .A1(n26), .B0(n1), .B1(n25), .Y(n13) );
  OAI22X1M U6 ( .A0(n29), .A1(n25), .B0(n1), .B1(n24), .Y(n14) );
  OAI22X1M U7 ( .A0(n29), .A1(n24), .B0(n1), .B1(n23), .Y(n15) );
  OAI22X1M U8 ( .A0(n29), .A1(n23), .B0(n1), .B1(n22), .Y(n16) );
  INVX2M U9 ( .A(n1), .Y(n29) );
  NAND2X2M U10 ( .A(deser_en), .B(N8), .Y(n1) );
  OAI2BB2X1M U11 ( .B0(n1), .B1(n28), .A0N(P_DATA[0]), .A1N(n1), .Y(n10) );
  OAI2BB2X1M U12 ( .B0(n29), .B1(n22), .A0N(sampled_bit), .A1N(n29), .Y(n17)
         );
  INVX2M U13 ( .A(P_DATA[2]), .Y(n27) );
  INVX2M U14 ( .A(P_DATA[6]), .Y(n23) );
  INVX2M U15 ( .A(P_DATA[7]), .Y(n22) );
  INVX2M U16 ( .A(P_DATA[3]), .Y(n26) );
  INVX2M U17 ( .A(P_DATA[1]), .Y(n28) );
  INVX2M U18 ( .A(P_DATA[4]), .Y(n25) );
  INVX2M U19 ( .A(P_DATA[5]), .Y(n24) );
  OR2X2M U20 ( .A(Prescale[1]), .B(Prescale[0]), .Y(n2) );
  CLKINVX1M U21 ( .A(Prescale[0]), .Y(N1) );
  OAI2BB1X1M U22 ( .A0N(Prescale[0]), .A1N(Prescale[1]), .B0(n2), .Y(N2) );
  OR2X1M U23 ( .A(n2), .B(Prescale[2]), .Y(n3) );
  OAI2BB1X1M U24 ( .A0N(n2), .A1N(Prescale[2]), .B0(n3), .Y(N3) );
  OR2X1M U25 ( .A(n3), .B(Prescale[3]), .Y(n4) );
  OAI2BB1X1M U26 ( .A0N(n3), .A1N(Prescale[3]), .B0(n4), .Y(N4) );
  OR2X1M U27 ( .A(n4), .B(Prescale[4]), .Y(n5) );
  OAI2BB1X1M U28 ( .A0N(n4), .A1N(Prescale[4]), .B0(n5), .Y(N5) );
  NOR2X1M U29 ( .A(n5), .B(Prescale[5]), .Y(N7) );
  AO21XLM U30 ( .A0(n5), .A1(Prescale[5]), .B0(N7), .Y(N6) );
  NOR2BX1M U31 ( .AN(edge_cnt[0]), .B(N1), .Y(n6) );
  OAI2B2X1M U32 ( .A1N(N2), .A0(n6), .B0(edge_cnt[1]), .B1(n6), .Y(n9) );
  NOR2BX1M U33 ( .AN(N1), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U34 ( .A1N(edge_cnt[1]), .A0(n7), .B0(N2), .B1(n7), .Y(n8) );
  NAND4BBX1M U35 ( .AN(N7), .BN(N6), .C(n9), .D(n8), .Y(n21) );
  CLKXOR2X2M U36 ( .A(N5), .B(edge_cnt[4]), .Y(n20) );
  CLKXOR2X2M U37 ( .A(N3), .B(edge_cnt[2]), .Y(n19) );
  CLKXOR2X2M U38 ( .A(N4), .B(edge_cnt[3]), .Y(n18) );
  NOR4X1M U39 ( .A(n21), .B(n20), .C(n19), .D(n18), .Y(N8) );
endmodule


module Parity_chk ( par_chk_en, PAR_TYP, sampled_bit, P_DATA, par_err );
  input [7:0] P_DATA;
  input par_chk_en, PAR_TYP, sampled_bit;
  output par_err;
  wire   n1, n2, n3, n4, n5, n6;

  NOR2BX4M U1 ( .AN(par_chk_en), .B(n1), .Y(par_err) );
  XOR3XLM U2 ( .A(n2), .B(n3), .C(n4), .Y(n1) );
  XNOR2X2M U3 ( .A(sampled_bit), .B(PAR_TYP), .Y(n4) );
  XOR3XLM U4 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n5), .Y(n3) );
  XNOR2X2M U5 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n5) );
  XOR3XLM U6 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n6), .Y(n2) );
  XNOR2X2M U7 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n6) );
endmodule


module strt_chk ( strt_chk_en, sampled_bit, strt_glitch );
  input strt_chk_en, sampled_bit;
  output strt_glitch;


  AND2X2M U1 ( .A(strt_chk_en), .B(sampled_bit), .Y(strt_glitch) );
endmodule


module stop_chk ( stp_chk_en, sampled_bit, stp_err );
  input stp_chk_en, sampled_bit;
  output stp_err;


  NOR2BX4M U1 ( .AN(stp_chk_en), .B(sampled_bit), .Y(stp_err) );
endmodule


module UART_RX ( CLK, RST, RX_IN, PAR_EN, PAR_TYP, Prescale, data_valid, 
        par_err, stp_err, P_DATA );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, RX_IN, PAR_EN, PAR_TYP;
  output data_valid, par_err, stp_err;
  wire   strt_glitch, enable, par_chk_en, strt_chk_en, stp_chk_en, deser_en,
         sampled_bit, n1, n2;
  wire   [3:0] bit_cnt;
  wire   [4:0] edge_cnt;

  FSM_RX I0 ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .PAR_EN(PAR_EN), .bit_cnt(
        bit_cnt), .par_err(par_err), .strt_glitch(strt_glitch), .stp_err(
        stp_err), .Prescale(Prescale), .edge_cnt(edge_cnt), .enable(enable), 
        .par_chk_en(par_chk_en), .strt_chk_en(strt_chk_en), .stp_chk_en(
        stp_chk_en), .deser_en(deser_en), .data_valid(data_valid) );
  data_sampling I1 ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .Prescale(Prescale), 
        .enable(enable), .edge_cnt(edge_cnt), .sampled_bit(sampled_bit) );
  edge_bit_cnt I2 ( .CLK(CLK), .RST(n1), .enable(enable), .PAR_EN(PAR_EN), 
        .Prescale(Prescale), .bit_cnt(bit_cnt), .edge_cnt(edge_cnt) );
  Deserializer I3 ( .CLK(CLK), .RST(n1), .sampled_bit(sampled_bit), .deser_en(
        deser_en), .Prescale(Prescale), .edge_cnt(edge_cnt), .P_DATA(P_DATA)
         );
  Parity_chk I4 ( .par_chk_en(par_chk_en), .PAR_TYP(PAR_TYP), .sampled_bit(
        sampled_bit), .P_DATA(P_DATA), .par_err(par_err) );
  strt_chk I5 ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .strt_glitch(strt_glitch) );
  stop_chk I6 ( .stp_chk_en(stp_chk_en), .sampled_bit(sampled_bit), .stp_err(
        stp_err) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART ( TX_CLK, RX_CLK, RST, TX_IN_P, TX_IN_V, RX_IN_S, Prescale, PAR_EN, 
        PAR_TYP, TX_OUT_S, busy, par_err, stp_err, RX_OUT_P, RX_OUT_V );
  input [7:0] TX_IN_P;
  input [5:0] Prescale;
  output [7:0] RX_OUT_P;
  input TX_CLK, RX_CLK, RST, TX_IN_V, RX_IN_S, PAR_EN, PAR_TYP;
  output TX_OUT_S, busy, par_err, stp_err, RX_OUT_V;
  wire   n1, n2;

  UART_TX I0 ( .CLK(TX_CLK), .RST(n1), .P_DATA(TX_IN_P), .Data_Valid(TX_IN_V), 
        .PAR_EN(PAR_EN), .PAR_TYP(PAR_TYP), .TX_OUT(TX_OUT_S), .busy(busy) );
  UART_RX I1 ( .CLK(RX_CLK), .RST(n1), .RX_IN(RX_IN_S), .PAR_EN(PAR_EN), 
        .PAR_TYP(PAR_TYP), .Prescale(Prescale), .data_valid(RX_OUT_V), 
        .par_err(par_err), .stp_err(stp_err), .P_DATA(RX_OUT_P) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module SYS_CTRL_DATAWIDTH8_FUN_WIDTH4_DEPTH16 ( ALU_OUT, OUT_VALID, RX_P_DATA, 
        RX_D_VLD, Rd_Data, Rd_Data_Valid, CLK, RST, FIFO_FULL, ALU_EN, Gate_EN, 
        ALU_FUN, Address, WrEn, Rd_En, WrData, TX_P_DATA, TX_D_VLD, clk_div_en
 );
  input [15:0] ALU_OUT;
  input [7:0] RX_P_DATA;
  input [7:0] Rd_Data;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_P_DATA;
  input OUT_VALID, RX_D_VLD, Rd_Data_Valid, CLK, RST, FIFO_FULL;
  output ALU_EN, Gate_EN, WrEn, Rd_En, TX_D_VLD, clk_div_en;
  wire   n10, n12, n13, n17, n19, n20, n22, n24, n25, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n51, n53, n54, n55, n56, n57, n58, n64, n65, n66, n67, n68, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86, n87, n88, n89, n3, n4, n5, n6, n7, n8, n9, n11, n14, n15,
         n16, n18, n21, n23, n26, n27, n37, n38, n50, n52, n59, n60, n61, n62,
         n63, n69, n90, n91, n92, n93, n94, n95, n96;
  wire   [3:0] C_S;
  wire   [3:0] N_S;
  wire   [15:0] ALU_OUT_REG;

  DFFRQX2M \ALU_OUT_REG_reg[15]  ( .D(n85), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[15]) );
  DFFRQX2M \ALU_OUT_REG_reg[14]  ( .D(n84), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[14]) );
  DFFRQX2M \ALU_OUT_REG_reg[13]  ( .D(n83), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[13]) );
  DFFRQX2M \ALU_OUT_REG_reg[12]  ( .D(n82), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[12]) );
  DFFRQX2M \ALU_OUT_REG_reg[11]  ( .D(n81), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[11]) );
  DFFRQX2M \ALU_OUT_REG_reg[10]  ( .D(n80), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[10]) );
  DFFRQX2M \ALU_OUT_REG_reg[9]  ( .D(n79), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[9]) );
  DFFRQX2M \ALU_OUT_REG_reg[8]  ( .D(n78), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[8]) );
  DFFRQX2M \ALU_OUT_REG_reg[7]  ( .D(n77), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[7]) );
  DFFRQX2M \ALU_OUT_REG_reg[6]  ( .D(n76), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[6]) );
  DFFRQX2M \ALU_OUT_REG_reg[5]  ( .D(n75), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[5]) );
  DFFRQX2M \ALU_OUT_REG_reg[4]  ( .D(n74), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[4]) );
  DFFRQX2M \ALU_OUT_REG_reg[3]  ( .D(n73), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[3]) );
  DFFRQX2M \ALU_OUT_REG_reg[2]  ( .D(n72), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[2]) );
  DFFRQX2M \ALU_OUT_REG_reg[1]  ( .D(n71), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[1]) );
  DFFRQX2M \ALU_OUT_REG_reg[0]  ( .D(n70), .CK(CLK), .RN(RST), .Q(
        ALU_OUT_REG[0]) );
  DFFRQX2M \Address_reg[1]  ( .D(n87), .CK(CLK), .RN(RST), .Q(Address[1]) );
  DFFRQX2M \Address_reg[2]  ( .D(n88), .CK(CLK), .RN(RST), .Q(Address[2]) );
  DFFRQX2M \Address_reg[3]  ( .D(n89), .CK(CLK), .RN(RST), .Q(Address[3]) );
  DFFRQX2M \Address_reg[0]  ( .D(n86), .CK(CLK), .RN(RST), .Q(Address[0]) );
  DFFRQX2M \C_S_reg[1]  ( .D(N_S[1]), .CK(CLK), .RN(RST), .Q(C_S[1]) );
  DFFRQX2M \C_S_reg[2]  ( .D(N_S[2]), .CK(CLK), .RN(RST), .Q(C_S[2]) );
  DFFRQX2M \C_S_reg[3]  ( .D(N_S[3]), .CK(CLK), .RN(RST), .Q(C_S[3]) );
  DFFRQX2M \C_S_reg[0]  ( .D(N_S[0]), .CK(CLK), .RN(RST), .Q(C_S[0]) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
  NOR2X2M U5 ( .A(n18), .B(n26), .Y(ALU_FUN[2]) );
  NOR2X2M U6 ( .A(n23), .B(n26), .Y(ALU_FUN[0]) );
  BUFX2M U7 ( .A(n20), .Y(n4) );
  INVX2M U8 ( .A(ALU_EN), .Y(n26) );
  INVX2M U9 ( .A(n41), .Y(n11) );
  NOR2X2M U10 ( .A(n42), .B(n27), .Y(ALU_EN) );
  NOR2X2M U11 ( .A(n21), .B(n26), .Y(ALU_FUN[1]) );
  NOR2X2M U12 ( .A(n16), .B(n26), .Y(ALU_FUN[3]) );
  NOR2X2M U13 ( .A(n4), .B(n15), .Y(WrData[4]) );
  NOR2X2M U14 ( .A(n23), .B(n4), .Y(WrData[0]) );
  NOR2X2M U15 ( .A(n21), .B(n4), .Y(WrData[1]) );
  NOR2X2M U16 ( .A(n18), .B(n4), .Y(WrData[2]) );
  NOR2X2M U17 ( .A(n16), .B(n4), .Y(WrData[3]) );
  NOR2X2M U18 ( .A(n60), .B(n19), .Y(n12) );
  OAI211X2M U19 ( .A0(n27), .A1(n51), .B0(n9), .C0(n53), .Y(N_S[1]) );
  AOI21X2M U20 ( .A0(n54), .A1(n27), .B0(n49), .Y(n53) );
  NAND2BX2M U21 ( .AN(n12), .B(n17), .Y(n10) );
  NAND3X2M U22 ( .A(n35), .B(n3), .C(n36), .Y(TX_D_VLD) );
  NAND4X2M U23 ( .A(n41), .B(n39), .C(n42), .D(n43), .Y(N_S[2]) );
  AOI211X2M U24 ( .A0(FIFO_FULL), .A1(n52), .B0(n60), .C0(n44), .Y(n43) );
  NOR4X1M U25 ( .A(n23), .B(n15), .C(n45), .D(n46), .Y(n44) );
  INVX2M U26 ( .A(n54), .Y(n61) );
  INVX2M U27 ( .A(n39), .Y(Rd_En) );
  INVX2M U28 ( .A(n46), .Y(n14) );
  INVX2M U29 ( .A(n40), .Y(n52) );
  INVX2M U30 ( .A(n4), .Y(WrEn) );
  OAI31X1M U31 ( .A0(n40), .A1(FIFO_FULL), .A2(n5), .B0(n3), .Y(N_S[3]) );
  NAND3X2M U32 ( .A(n59), .B(n63), .C(n48), .Y(n45) );
  NAND2X2M U33 ( .A(n14), .B(n58), .Y(n41) );
  BUFX2M U34 ( .A(n8), .Y(n5) );
  BUFX2M U35 ( .A(n8), .Y(n6) );
  BUFX2M U36 ( .A(n8), .Y(n7) );
  INVX2M U37 ( .A(n35), .Y(n50) );
  NAND2X2M U38 ( .A(n42), .B(n40), .Y(Gate_EN) );
  INVX2M U39 ( .A(n36), .Y(n37) );
  NOR2X2M U40 ( .A(n62), .B(C_S[3]), .Y(n54) );
  NAND3X2M U41 ( .A(C_S[2]), .B(C_S[0]), .C(n54), .Y(n42) );
  INVX2M U42 ( .A(RX_D_VLD), .Y(n27) );
  INVX2M U43 ( .A(C_S[1]), .Y(n62) );
  NOR3BX2M U44 ( .AN(n17), .B(C_S[3]), .C(n27), .Y(n19) );
  NOR3X2M U45 ( .A(n63), .B(C_S[0]), .C(n61), .Y(n49) );
  NOR2X2M U46 ( .A(C_S[1]), .B(C_S[3]), .Y(n48) );
  OAI221X1M U47 ( .A0(n10), .A1(n23), .B0(C_S[0]), .B1(n12), .C0(n13), .Y(n86)
         );
  NAND2X2M U48 ( .A(Address[0]), .B(n12), .Y(n13) );
  NAND4X2M U49 ( .A(RX_P_DATA[7]), .B(RX_P_DATA[3]), .C(RX_P_DATA[6]), .D(n68), 
        .Y(n46) );
  NOR4X1M U50 ( .A(RX_P_DATA[5]), .B(RX_P_DATA[1]), .C(n27), .D(n18), .Y(n68)
         );
  NOR2BX2M U51 ( .AN(RX_P_DATA[5]), .B(n4), .Y(WrData[5]) );
  NOR2BX2M U52 ( .AN(RX_P_DATA[6]), .B(n4), .Y(WrData[6]) );
  NOR2BX2M U53 ( .AN(RX_P_DATA[7]), .B(n4), .Y(WrData[7]) );
  NAND2X2M U54 ( .A(n19), .B(C_S[1]), .Y(n39) );
  NOR2X2M U55 ( .A(n59), .B(C_S[2]), .Y(n17) );
  NAND3X2M U56 ( .A(n48), .B(n59), .C(C_S[2]), .Y(n40) );
  INVX2M U57 ( .A(C_S[0]), .Y(n59) );
  INVX2M U58 ( .A(n64), .Y(n9) );
  OAI32X1M U59 ( .A0(n65), .A1(n15), .A2(n45), .B0(n66), .B1(RX_D_VLD), .Y(n64) );
  AOI21BX2M U60 ( .A0(n17), .A1(n54), .B0N(n42), .Y(n66) );
  OAI21X2M U61 ( .A0(n14), .A1(n57), .B0(RX_P_DATA[0]), .Y(n65) );
  NAND3X2M U62 ( .A(n17), .B(n62), .C(C_S[3]), .Y(n35) );
  OAI2BB2X1M U63 ( .B0(n10), .B1(n16), .A0N(Address[3]), .A1N(n12), .Y(n89) );
  OAI2BB2X1M U64 ( .B0(n10), .B1(n21), .A0N(Address[1]), .A1N(n12), .Y(n87) );
  OAI2BB2X1M U65 ( .B0(n10), .B1(n18), .A0N(Address[2]), .A1N(n12), .Y(n88) );
  OAI21X2M U66 ( .A0(n22), .A1(n60), .B0(RX_D_VLD), .Y(n20) );
  NOR2X2M U67 ( .A(C_S[0]), .B(n61), .Y(n22) );
  INVX2M U68 ( .A(RX_P_DATA[1]), .Y(n21) );
  INVX2M U69 ( .A(RX_P_DATA[2]), .Y(n18) );
  INVX2M U70 ( .A(RX_P_DATA[0]), .Y(n23) );
  BUFX2M U71 ( .A(n24), .Y(n3) );
  NAND4X2M U72 ( .A(C_S[3]), .B(n59), .C(n62), .D(n63), .Y(n24) );
  INVX2M U73 ( .A(C_S[2]), .Y(n63) );
  NAND2X2M U74 ( .A(Rd_Data_Valid), .B(n52), .Y(n36) );
  INVX2M U75 ( .A(n47), .Y(n60) );
  AOI31X2M U76 ( .A0(C_S[2]), .A1(C_S[0]), .A2(n48), .B0(n49), .Y(n47) );
  INVX2M U77 ( .A(RX_P_DATA[3]), .Y(n16) );
  AND4X2M U78 ( .A(RX_P_DATA[7]), .B(RX_P_DATA[3]), .C(RX_P_DATA[5]), .D(n67), 
        .Y(n57) );
  NOR4X1M U79 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n27), .D(n21), .Y(n67)
         );
  NAND3X2M U80 ( .A(n55), .B(n9), .C(n56), .Y(N_S[0]) );
  AOI2BB2XLM U81 ( .B0(n49), .B1(RX_D_VLD), .A0N(n51), .A1N(RX_D_VLD), .Y(n55)
         );
  AOI211X2M U82 ( .A0(n57), .A1(n58), .B0(n38), .C0(n11), .Y(n56) );
  INVX2M U83 ( .A(n3), .Y(n38) );
  NOR3X2M U84 ( .A(RX_P_DATA[0]), .B(RX_P_DATA[4]), .C(n45), .Y(n58) );
  OAI21X2M U85 ( .A0(n96), .A1(n3), .B0(n34), .Y(TX_P_DATA[0]) );
  AOI22X1M U86 ( .A0(Rd_Data[0]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[8]), .Y(
        n34) );
  OAI21X2M U87 ( .A0(n95), .A1(n3), .B0(n33), .Y(TX_P_DATA[1]) );
  AOI22X1M U88 ( .A0(Rd_Data[1]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[9]), .Y(
        n33) );
  OAI21X2M U89 ( .A0(n94), .A1(n3), .B0(n32), .Y(TX_P_DATA[2]) );
  AOI22X1M U90 ( .A0(Rd_Data[2]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[10]), 
        .Y(n32) );
  OAI21X2M U91 ( .A0(n93), .A1(n3), .B0(n31), .Y(TX_P_DATA[3]) );
  AOI22X1M U92 ( .A0(Rd_Data[3]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[11]), 
        .Y(n31) );
  OAI21X2M U93 ( .A0(n92), .A1(n3), .B0(n30), .Y(TX_P_DATA[4]) );
  AOI22X1M U94 ( .A0(Rd_Data[4]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[12]), 
        .Y(n30) );
  OAI21X2M U95 ( .A0(n91), .A1(n3), .B0(n29), .Y(TX_P_DATA[5]) );
  AOI22X1M U96 ( .A0(Rd_Data[5]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[13]), 
        .Y(n29) );
  OAI21X2M U97 ( .A0(n90), .A1(n3), .B0(n28), .Y(TX_P_DATA[6]) );
  AOI22X1M U98 ( .A0(Rd_Data[6]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[14]), 
        .Y(n28) );
  OAI21X2M U99 ( .A0(n69), .A1(n3), .B0(n25), .Y(TX_P_DATA[7]) );
  AOI22X1M U100 ( .A0(Rd_Data[7]), .A1(n37), .B0(n50), .B1(ALU_OUT_REG[15]), 
        .Y(n25) );
  OAI2BB2X1M U101 ( .B0(OUT_VALID), .B1(n96), .A0N(OUT_VALID), .A1N(ALU_OUT[0]), .Y(n70) );
  OAI2BB2X1M U102 ( .B0(OUT_VALID), .B1(n95), .A0N(ALU_OUT[1]), .A1N(OUT_VALID), .Y(n71) );
  OAI2BB2X1M U103 ( .B0(OUT_VALID), .B1(n94), .A0N(ALU_OUT[2]), .A1N(OUT_VALID), .Y(n72) );
  OAI2BB2X1M U104 ( .B0(OUT_VALID), .B1(n93), .A0N(ALU_OUT[3]), .A1N(OUT_VALID), .Y(n73) );
  OAI2BB2X1M U105 ( .B0(OUT_VALID), .B1(n92), .A0N(ALU_OUT[4]), .A1N(OUT_VALID), .Y(n74) );
  OAI2BB2X1M U106 ( .B0(OUT_VALID), .B1(n91), .A0N(ALU_OUT[5]), .A1N(OUT_VALID), .Y(n75) );
  OAI2BB2X1M U107 ( .B0(OUT_VALID), .B1(n90), .A0N(ALU_OUT[6]), .A1N(OUT_VALID), .Y(n76) );
  OAI2BB2X1M U108 ( .B0(OUT_VALID), .B1(n69), .A0N(ALU_OUT[7]), .A1N(OUT_VALID), .Y(n77) );
  NAND2X2M U109 ( .A(n48), .B(C_S[0]), .Y(n51) );
  INVX2M U110 ( .A(RX_P_DATA[4]), .Y(n15) );
  AO22X1M U111 ( .A0(n6), .A1(ALU_OUT_REG[8]), .B0(ALU_OUT[8]), .B1(OUT_VALID), 
        .Y(n78) );
  AO22X1M U112 ( .A0(n7), .A1(ALU_OUT_REG[9]), .B0(ALU_OUT[9]), .B1(OUT_VALID), 
        .Y(n79) );
  AO22X1M U113 ( .A0(n7), .A1(ALU_OUT_REG[10]), .B0(ALU_OUT[10]), .B1(
        OUT_VALID), .Y(n80) );
  AO22X1M U114 ( .A0(n7), .A1(ALU_OUT_REG[11]), .B0(ALU_OUT[11]), .B1(
        OUT_VALID), .Y(n81) );
  AO22X1M U115 ( .A0(n7), .A1(ALU_OUT_REG[12]), .B0(ALU_OUT[12]), .B1(
        OUT_VALID), .Y(n82) );
  AO22X1M U116 ( .A0(n7), .A1(ALU_OUT_REG[13]), .B0(ALU_OUT[13]), .B1(
        OUT_VALID), .Y(n83) );
  AO22X1M U117 ( .A0(n7), .A1(ALU_OUT_REG[14]), .B0(ALU_OUT[14]), .B1(
        OUT_VALID), .Y(n84) );
  AO22X1M U118 ( .A0(n7), .A1(ALU_OUT_REG[15]), .B0(ALU_OUT[15]), .B1(
        OUT_VALID), .Y(n85) );
  INVX2M U119 ( .A(ALU_OUT_REG[0]), .Y(n96) );
  INVX2M U120 ( .A(ALU_OUT_REG[1]), .Y(n95) );
  INVX2M U121 ( .A(ALU_OUT_REG[2]), .Y(n94) );
  INVX2M U122 ( .A(ALU_OUT_REG[3]), .Y(n93) );
  INVX2M U123 ( .A(ALU_OUT_REG[4]), .Y(n92) );
  INVX2M U124 ( .A(ALU_OUT_REG[5]), .Y(n91) );
  INVX2M U125 ( .A(ALU_OUT_REG[6]), .Y(n90) );
  INVX2M U126 ( .A(ALU_OUT_REG[7]), .Y(n69) );
  INVX2M U127 ( .A(OUT_VALID), .Y(n8) );
endmodule


module RegFile_DATAWIDTH8_DEPTH16 ( WrData, Address, WrEn, RdEn, CLK, RST, 
        RdData, RdData_Valid, REG0, REG1, REG2, REG3 );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input WrEn, RdEn, CLK, RST;
  output RdData_Valid;
  wire   N11, N12, N13, N14, \Reg_File[15][7] , \Reg_File[15][6] ,
         \Reg_File[15][5] , \Reg_File[15][4] , \Reg_File[15][3] ,
         \Reg_File[15][2] , \Reg_File[15][1] , \Reg_File[15][0] ,
         \Reg_File[14][7] , \Reg_File[14][6] , \Reg_File[14][5] ,
         \Reg_File[14][4] , \Reg_File[14][3] , \Reg_File[14][2] ,
         \Reg_File[14][1] , \Reg_File[14][0] , \Reg_File[13][7] ,
         \Reg_File[13][6] , \Reg_File[13][5] , \Reg_File[13][4] ,
         \Reg_File[13][3] , \Reg_File[13][2] , \Reg_File[13][1] ,
         \Reg_File[13][0] , \Reg_File[12][7] , \Reg_File[12][6] ,
         \Reg_File[12][5] , \Reg_File[12][4] , \Reg_File[12][3] ,
         \Reg_File[12][2] , \Reg_File[12][1] , \Reg_File[12][0] ,
         \Reg_File[11][7] , \Reg_File[11][6] , \Reg_File[11][5] ,
         \Reg_File[11][4] , \Reg_File[11][3] , \Reg_File[11][2] ,
         \Reg_File[11][1] , \Reg_File[11][0] , \Reg_File[10][7] ,
         \Reg_File[10][6] , \Reg_File[10][5] , \Reg_File[10][4] ,
         \Reg_File[10][3] , \Reg_File[10][2] , \Reg_File[10][1] ,
         \Reg_File[10][0] , \Reg_File[9][7] , \Reg_File[9][6] ,
         \Reg_File[9][5] , \Reg_File[9][4] , \Reg_File[9][3] ,
         \Reg_File[9][2] , \Reg_File[9][1] , \Reg_File[9][0] ,
         \Reg_File[8][7] , \Reg_File[8][6] , \Reg_File[8][5] ,
         \Reg_File[8][4] , \Reg_File[8][3] , \Reg_File[8][2] ,
         \Reg_File[8][1] , \Reg_File[8][0] , \Reg_File[7][7] ,
         \Reg_File[7][6] , \Reg_File[7][5] , \Reg_File[7][4] ,
         \Reg_File[7][3] , \Reg_File[7][2] , \Reg_File[7][1] ,
         \Reg_File[7][0] , \Reg_File[6][7] , \Reg_File[6][6] ,
         \Reg_File[6][5] , \Reg_File[6][4] , \Reg_File[6][3] ,
         \Reg_File[6][2] , \Reg_File[6][1] , \Reg_File[6][0] ,
         \Reg_File[5][7] , \Reg_File[5][6] , \Reg_File[5][5] ,
         \Reg_File[5][4] , \Reg_File[5][3] , \Reg_File[5][2] ,
         \Reg_File[5][1] , \Reg_File[5][0] , \Reg_File[4][7] ,
         \Reg_File[4][6] , \Reg_File[4][5] , \Reg_File[4][4] ,
         \Reg_File[4][3] , \Reg_File[4][2] , \Reg_File[4][1] ,
         \Reg_File[4][0] , N36, N37, N38, N39, N40, N41, N42, N43, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98,
         n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n173, n174, n175, n176,
         n177, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n178, n179,
         n180, n181, n182, n183, n184, n185, n186, n187, n188, n189, n190,
         n191, n192, n193, n194, n195, n196, n197, n198, n199, n200, n201,
         n202, n203, n204, n205, n206, n207, n208, n209, n210, n211, n212,
         n213, n214, n215, n216, n217, n218, n219, n220, n221, n222, n223,
         n224, n225, n226, n227, n228, n229;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];

  DFFRQX2M \Reg_File_reg[13][7]  ( .D(n161), .CK(CLK), .RN(n213), .Q(
        \Reg_File[13][7] ) );
  DFFRQX2M \Reg_File_reg[13][6]  ( .D(n160), .CK(CLK), .RN(n213), .Q(
        \Reg_File[13][6] ) );
  DFFRQX2M \Reg_File_reg[13][5]  ( .D(n159), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][5] ) );
  DFFRQX2M \Reg_File_reg[13][4]  ( .D(n158), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][4] ) );
  DFFRQX2M \Reg_File_reg[13][3]  ( .D(n157), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][3] ) );
  DFFRQX2M \Reg_File_reg[13][2]  ( .D(n156), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][2] ) );
  DFFRQX2M \Reg_File_reg[13][1]  ( .D(n155), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][1] ) );
  DFFRQX2M \Reg_File_reg[13][0]  ( .D(n154), .CK(CLK), .RN(n212), .Q(
        \Reg_File[13][0] ) );
  DFFRQX2M \Reg_File_reg[9][7]  ( .D(n129), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][7] ) );
  DFFRQX2M \Reg_File_reg[9][6]  ( .D(n128), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][6] ) );
  DFFRQX2M \Reg_File_reg[9][5]  ( .D(n127), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][5] ) );
  DFFRQX2M \Reg_File_reg[9][4]  ( .D(n126), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][4] ) );
  DFFRQX2M \Reg_File_reg[9][3]  ( .D(n125), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][3] ) );
  DFFRQX2M \Reg_File_reg[9][2]  ( .D(n124), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][2] ) );
  DFFRQX2M \Reg_File_reg[9][1]  ( .D(n123), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][1] ) );
  DFFRQX2M \Reg_File_reg[9][0]  ( .D(n122), .CK(CLK), .RN(n210), .Q(
        \Reg_File[9][0] ) );
  DFFRQX2M \Reg_File_reg[5][7]  ( .D(n97), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][7] ) );
  DFFRQX2M \Reg_File_reg[5][6]  ( .D(n96), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][6] ) );
  DFFRQX2M \Reg_File_reg[5][5]  ( .D(n95), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][5] ) );
  DFFRQX2M \Reg_File_reg[5][4]  ( .D(n94), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][4] ) );
  DFFRQX2M \Reg_File_reg[5][3]  ( .D(n93), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][3] ) );
  DFFRQX2M \Reg_File_reg[5][2]  ( .D(n92), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][2] ) );
  DFFRQX2M \Reg_File_reg[5][1]  ( .D(n91), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][1] ) );
  DFFRQX2M \Reg_File_reg[5][0]  ( .D(n90), .CK(CLK), .RN(n208), .Q(
        \Reg_File[5][0] ) );
  DFFRQX2M \Reg_File_reg[15][7]  ( .D(n177), .CK(CLK), .RN(n205), .Q(
        \Reg_File[15][7] ) );
  DFFRQX2M \Reg_File_reg[15][6]  ( .D(n176), .CK(CLK), .RN(n214), .Q(
        \Reg_File[15][6] ) );
  DFFRQX2M \Reg_File_reg[15][5]  ( .D(n175), .CK(CLK), .RN(n214), .Q(
        \Reg_File[15][5] ) );
  DFFRQX2M \Reg_File_reg[15][4]  ( .D(n174), .CK(CLK), .RN(n213), .Q(
        \Reg_File[15][4] ) );
  DFFRQX2M \Reg_File_reg[15][3]  ( .D(n173), .CK(CLK), .RN(n213), .Q(
        \Reg_File[15][3] ) );
  DFFRQX2M \Reg_File_reg[15][2]  ( .D(n172), .CK(CLK), .RN(n213), .Q(
        \Reg_File[15][2] ) );
  DFFRQX2M \Reg_File_reg[15][1]  ( .D(n171), .CK(CLK), .RN(n213), .Q(
        \Reg_File[15][1] ) );
  DFFRQX2M \Reg_File_reg[15][0]  ( .D(n170), .CK(CLK), .RN(n213), .Q(
        \Reg_File[15][0] ) );
  DFFRQX2M \Reg_File_reg[11][7]  ( .D(n145), .CK(CLK), .RN(n212), .Q(
        \Reg_File[11][7] ) );
  DFFRQX2M \Reg_File_reg[11][6]  ( .D(n144), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][6] ) );
  DFFRQX2M \Reg_File_reg[11][5]  ( .D(n143), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][5] ) );
  DFFRQX2M \Reg_File_reg[11][4]  ( .D(n142), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][4] ) );
  DFFRQX2M \Reg_File_reg[11][3]  ( .D(n141), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][3] ) );
  DFFRQX2M \Reg_File_reg[11][2]  ( .D(n140), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][2] ) );
  DFFRQX2M \Reg_File_reg[11][1]  ( .D(n139), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][1] ) );
  DFFRQX2M \Reg_File_reg[11][0]  ( .D(n138), .CK(CLK), .RN(n211), .Q(
        \Reg_File[11][0] ) );
  DFFRQX2M \Reg_File_reg[7][7]  ( .D(n113), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][7] ) );
  DFFRQX2M \Reg_File_reg[7][6]  ( .D(n112), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][6] ) );
  DFFRQX2M \Reg_File_reg[7][5]  ( .D(n111), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][5] ) );
  DFFRQX2M \Reg_File_reg[7][4]  ( .D(n110), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][4] ) );
  DFFRQX2M \Reg_File_reg[7][3]  ( .D(n109), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][3] ) );
  DFFRQX2M \Reg_File_reg[7][2]  ( .D(n108), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][2] ) );
  DFFRQX2M \Reg_File_reg[7][1]  ( .D(n107), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][1] ) );
  DFFRQX2M \Reg_File_reg[7][0]  ( .D(n106), .CK(CLK), .RN(n209), .Q(
        \Reg_File[7][0] ) );
  DFFRQX2M \Reg_File_reg[14][7]  ( .D(n169), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][7] ) );
  DFFRQX2M \Reg_File_reg[14][6]  ( .D(n168), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][6] ) );
  DFFRQX2M \Reg_File_reg[14][5]  ( .D(n167), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][5] ) );
  DFFRQX2M \Reg_File_reg[14][4]  ( .D(n166), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][4] ) );
  DFFRQX2M \Reg_File_reg[14][3]  ( .D(n165), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][3] ) );
  DFFRQX2M \Reg_File_reg[14][2]  ( .D(n164), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][2] ) );
  DFFRQX2M \Reg_File_reg[14][1]  ( .D(n163), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][1] ) );
  DFFRQX2M \Reg_File_reg[14][0]  ( .D(n162), .CK(CLK), .RN(n213), .Q(
        \Reg_File[14][0] ) );
  DFFRQX2M \Reg_File_reg[10][7]  ( .D(n137), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][7] ) );
  DFFRQX2M \Reg_File_reg[10][6]  ( .D(n136), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][6] ) );
  DFFRQX2M \Reg_File_reg[10][5]  ( .D(n135), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][5] ) );
  DFFRQX2M \Reg_File_reg[10][4]  ( .D(n134), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][4] ) );
  DFFRQX2M \Reg_File_reg[10][3]  ( .D(n133), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][3] ) );
  DFFRQX2M \Reg_File_reg[10][2]  ( .D(n132), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][2] ) );
  DFFRQX2M \Reg_File_reg[10][1]  ( .D(n131), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][1] ) );
  DFFRQX2M \Reg_File_reg[10][0]  ( .D(n130), .CK(CLK), .RN(n211), .Q(
        \Reg_File[10][0] ) );
  DFFRQX2M \Reg_File_reg[6][7]  ( .D(n105), .CK(CLK), .RN(n209), .Q(
        \Reg_File[6][7] ) );
  DFFRQX2M \Reg_File_reg[6][6]  ( .D(n104), .CK(CLK), .RN(n209), .Q(
        \Reg_File[6][6] ) );
  DFFRQX2M \Reg_File_reg[6][5]  ( .D(n103), .CK(CLK), .RN(n209), .Q(
        \Reg_File[6][5] ) );
  DFFRQX2M \Reg_File_reg[6][4]  ( .D(n102), .CK(CLK), .RN(n209), .Q(
        \Reg_File[6][4] ) );
  DFFRQX2M \Reg_File_reg[6][3]  ( .D(n101), .CK(CLK), .RN(n209), .Q(
        \Reg_File[6][3] ) );
  DFFRQX2M \Reg_File_reg[6][2]  ( .D(n100), .CK(CLK), .RN(n208), .Q(
        \Reg_File[6][2] ) );
  DFFRQX2M \Reg_File_reg[6][1]  ( .D(n99), .CK(CLK), .RN(n208), .Q(
        \Reg_File[6][1] ) );
  DFFRQX2M \Reg_File_reg[6][0]  ( .D(n98), .CK(CLK), .RN(n208), .Q(
        \Reg_File[6][0] ) );
  DFFRQX2M \Reg_File_reg[12][7]  ( .D(n153), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][7] ) );
  DFFRQX2M \Reg_File_reg[12][6]  ( .D(n152), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][6] ) );
  DFFRQX2M \Reg_File_reg[12][5]  ( .D(n151), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][5] ) );
  DFFRQX2M \Reg_File_reg[12][4]  ( .D(n150), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][4] ) );
  DFFRQX2M \Reg_File_reg[12][3]  ( .D(n149), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][3] ) );
  DFFRQX2M \Reg_File_reg[12][2]  ( .D(n148), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][2] ) );
  DFFRQX2M \Reg_File_reg[12][1]  ( .D(n147), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][1] ) );
  DFFRQX2M \Reg_File_reg[12][0]  ( .D(n146), .CK(CLK), .RN(n212), .Q(
        \Reg_File[12][0] ) );
  DFFRQX2M \Reg_File_reg[8][7]  ( .D(n121), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][7] ) );
  DFFRQX2M \Reg_File_reg[8][6]  ( .D(n120), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][6] ) );
  DFFRQX2M \Reg_File_reg[8][5]  ( .D(n119), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][5] ) );
  DFFRQX2M \Reg_File_reg[8][4]  ( .D(n118), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][4] ) );
  DFFRQX2M \Reg_File_reg[8][3]  ( .D(n117), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][3] ) );
  DFFRQX2M \Reg_File_reg[8][2]  ( .D(n116), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][2] ) );
  DFFRQX2M \Reg_File_reg[8][1]  ( .D(n115), .CK(CLK), .RN(n210), .Q(
        \Reg_File[8][1] ) );
  DFFRQX2M \Reg_File_reg[8][0]  ( .D(n114), .CK(CLK), .RN(n209), .Q(
        \Reg_File[8][0] ) );
  DFFRQX2M \Reg_File_reg[4][7]  ( .D(n89), .CK(CLK), .RN(n208), .Q(
        \Reg_File[4][7] ) );
  DFFRQX2M \Reg_File_reg[4][6]  ( .D(n88), .CK(CLK), .RN(n208), .Q(
        \Reg_File[4][6] ) );
  DFFRQX2M \Reg_File_reg[4][5]  ( .D(n87), .CK(CLK), .RN(n208), .Q(
        \Reg_File[4][5] ) );
  DFFRQX2M \Reg_File_reg[4][4]  ( .D(n86), .CK(CLK), .RN(n208), .Q(
        \Reg_File[4][4] ) );
  DFFRQX2M \Reg_File_reg[4][3]  ( .D(n85), .CK(CLK), .RN(n207), .Q(
        \Reg_File[4][3] ) );
  DFFRQX2M \Reg_File_reg[4][2]  ( .D(n84), .CK(CLK), .RN(n207), .Q(
        \Reg_File[4][2] ) );
  DFFRQX2M \Reg_File_reg[4][1]  ( .D(n83), .CK(CLK), .RN(n207), .Q(
        \Reg_File[4][1] ) );
  DFFRQX2M \Reg_File_reg[4][0]  ( .D(n82), .CK(CLK), .RN(n207), .Q(
        \Reg_File[4][0] ) );
  DFFRQX2M \Reg_File_reg[3][0]  ( .D(n74), .CK(CLK), .RN(n207), .Q(REG3[0]) );
  DFFRQX2M \RdData_reg[7]  ( .D(n49), .CK(CLK), .RN(n205), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n48), .CK(CLK), .RN(n205), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n47), .CK(CLK), .RN(n205), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n46), .CK(CLK), .RN(n205), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n45), .CK(CLK), .RN(n205), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n44), .CK(CLK), .RN(n205), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n43), .CK(CLK), .RN(n205), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n42), .CK(CLK), .RN(n205), .Q(RdData[0]) );
  DFFRQX2M \Reg_File_reg[3][2]  ( .D(n76), .CK(CLK), .RN(n207), .Q(REG3[2]) );
  DFFRQX2M \Reg_File_reg[3][3]  ( .D(n77), .CK(CLK), .RN(n207), .Q(REG3[3]) );
  DFFRQX2M \Reg_File_reg[3][4]  ( .D(n78), .CK(CLK), .RN(n207), .Q(REG3[4]) );
  DFFRQX2M \Reg_File_reg[3][7]  ( .D(n81), .CK(CLK), .RN(n207), .Q(REG3[7]) );
  DFFRQX2M \Reg_File_reg[3][6]  ( .D(n80), .CK(CLK), .RN(n207), .Q(REG3[6]) );
  DFFSQX2M \Reg_File_reg[3][5]  ( .D(n79), .CK(CLK), .SN(n205), .Q(REG3[5]) );
  DFFRQX2M \Reg_File_reg[2][1]  ( .D(n67), .CK(CLK), .RN(n206), .Q(REG2[1]) );
  DFFRQX2M RdData_Valid_reg ( .D(n41), .CK(CLK), .RN(n209), .Q(RdData_Valid)
         );
  DFFRQX2M \Reg_File_reg[3][1]  ( .D(n75), .CK(CLK), .RN(n207), .Q(REG3[1]) );
  DFFSQX2M \Reg_File_reg[2][0]  ( .D(n66), .CK(CLK), .SN(n205), .Q(REG2[0]) );
  DFFSQX2M \Reg_File_reg[2][7]  ( .D(n73), .CK(CLK), .SN(n205), .Q(REG2[7]) );
  DFFRQX2M \Reg_File_reg[2][6]  ( .D(n72), .CK(CLK), .RN(n207), .Q(REG2[6]) );
  DFFRQX2M \Reg_File_reg[2][4]  ( .D(n70), .CK(CLK), .RN(n207), .Q(REG2[4]) );
  DFFRQX2M \Reg_File_reg[2][3]  ( .D(n69), .CK(CLK), .RN(n206), .Q(REG2[3]) );
  DFFRQX2M \Reg_File_reg[2][5]  ( .D(n71), .CK(CLK), .RN(n207), .Q(REG2[5]) );
  DFFRQX2M \Reg_File_reg[2][2]  ( .D(n68), .CK(CLK), .RN(n207), .Q(REG2[2]) );
  DFFRQX2M \Reg_File_reg[0][1]  ( .D(n51), .CK(CLK), .RN(n205), .Q(REG0[1]) );
  DFFRQX2M \Reg_File_reg[0][0]  ( .D(n50), .CK(CLK), .RN(n205), .Q(REG0[0]) );
  DFFRQX2M \Reg_File_reg[0][2]  ( .D(n52), .CK(CLK), .RN(n205), .Q(REG0[2]) );
  DFFRQX2M \Reg_File_reg[0][3]  ( .D(n53), .CK(CLK), .RN(n206), .Q(REG0[3]) );
  DFFRQX2M \Reg_File_reg[0][4]  ( .D(n54), .CK(CLK), .RN(n206), .Q(REG0[4]) );
  DFFRQX2M \Reg_File_reg[0][5]  ( .D(n55), .CK(CLK), .RN(n206), .Q(REG0[5]) );
  DFFRQX2M \Reg_File_reg[0][7]  ( .D(n57), .CK(CLK), .RN(n206), .Q(REG0[7]) );
  DFFRQX2M \Reg_File_reg[0][6]  ( .D(n56), .CK(CLK), .RN(n206), .Q(REG0[6]) );
  DFFRQX2M \Reg_File_reg[1][7]  ( .D(n65), .CK(CLK), .RN(n206), .Q(REG1[7]) );
  DFFRQX2M \Reg_File_reg[1][6]  ( .D(n64), .CK(CLK), .RN(n206), .Q(REG1[6]) );
  DFFRQX2M \Reg_File_reg[1][1]  ( .D(n59), .CK(CLK), .RN(n206), .Q(REG1[1]) );
  DFFRQX2M \Reg_File_reg[1][4]  ( .D(n62), .CK(CLK), .RN(n206), .Q(REG1[4]) );
  DFFRQX2M \Reg_File_reg[1][5]  ( .D(n63), .CK(CLK), .RN(n206), .Q(REG1[5]) );
  DFFRQX2M \Reg_File_reg[1][2]  ( .D(n60), .CK(CLK), .RN(n206), .Q(REG1[2]) );
  DFFRQX2M \Reg_File_reg[1][3]  ( .D(n61), .CK(CLK), .RN(n206), .Q(REG1[3]) );
  DFFRQX2M \Reg_File_reg[1][0]  ( .D(n58), .CK(CLK), .RN(n206), .Q(REG1[0]) );
  NOR2X2M U3 ( .A(n204), .B(N13), .Y(n21) );
  NOR2X2M U4 ( .A(n199), .B(N13), .Y(n16) );
  INVX2M U5 ( .A(n200), .Y(n201) );
  INVX2M U6 ( .A(n198), .Y(n199) );
  INVX2M U7 ( .A(n200), .Y(n202) );
  BUFX2M U8 ( .A(n203), .Y(n200) );
  INVX2M U9 ( .A(n14), .Y(n228) );
  BUFX2M U10 ( .A(n204), .Y(n198) );
  NAND2X2M U11 ( .A(RdEn), .B(n229), .Y(n14) );
  NOR2X2M U12 ( .A(n229), .B(RdEn), .Y(n13) );
  BUFX2M U13 ( .A(n219), .Y(n205) );
  BUFX2M U14 ( .A(n219), .Y(n206) );
  BUFX2M U15 ( .A(n218), .Y(n207) );
  BUFX2M U16 ( .A(n218), .Y(n208) );
  BUFX2M U17 ( .A(n217), .Y(n209) );
  BUFX2M U18 ( .A(n217), .Y(n210) );
  BUFX2M U19 ( .A(n216), .Y(n211) );
  BUFX2M U20 ( .A(n216), .Y(n212) );
  BUFX2M U21 ( .A(n215), .Y(n213) );
  BUFX2M U22 ( .A(n215), .Y(n214) );
  NAND2X2M U23 ( .A(n19), .B(n16), .Y(n18) );
  NAND2X2M U24 ( .A(n21), .B(n17), .Y(n20) );
  NAND2X2M U25 ( .A(n21), .B(n19), .Y(n22) );
  NAND2X2M U26 ( .A(n24), .B(n17), .Y(n23) );
  NAND2X2M U27 ( .A(n24), .B(n19), .Y(n25) );
  NAND2X2M U28 ( .A(n27), .B(n17), .Y(n26) );
  NAND2X2M U29 ( .A(n27), .B(n19), .Y(n29) );
  NAND2X2M U30 ( .A(n31), .B(n16), .Y(n30) );
  NAND2X2M U31 ( .A(n33), .B(n16), .Y(n32) );
  NAND2X2M U32 ( .A(n31), .B(n21), .Y(n34) );
  NAND2X2M U33 ( .A(n33), .B(n21), .Y(n35) );
  NAND2X2M U34 ( .A(n31), .B(n24), .Y(n36) );
  NAND2X2M U35 ( .A(n33), .B(n24), .Y(n37) );
  NAND2X2M U36 ( .A(n31), .B(n27), .Y(n38) );
  NAND2X2M U37 ( .A(n33), .B(n27), .Y(n40) );
  NAND2X2M U38 ( .A(n16), .B(n17), .Y(n15) );
  INVX2M U39 ( .A(WrData[4]), .Y(n223) );
  INVX2M U40 ( .A(WrData[0]), .Y(n227) );
  INVX2M U41 ( .A(WrData[1]), .Y(n226) );
  INVX2M U42 ( .A(WrData[2]), .Y(n225) );
  INVX2M U43 ( .A(WrData[3]), .Y(n224) );
  AND2X2M U44 ( .A(n28), .B(n203), .Y(n17) );
  AND2X2M U45 ( .A(n28), .B(N11), .Y(n19) );
  AND2X2M U46 ( .A(n39), .B(n203), .Y(n31) );
  AND2X2M U47 ( .A(n39), .B(N11), .Y(n33) );
  INVX2M U48 ( .A(WrEn), .Y(n229) );
  BUFX2M U49 ( .A(RST), .Y(n218) );
  BUFX2M U50 ( .A(RST), .Y(n217) );
  BUFX2M U51 ( .A(RST), .Y(n216) );
  BUFX2M U52 ( .A(RST), .Y(n215) );
  BUFX2M U53 ( .A(RST), .Y(n219) );
  INVX2M U54 ( .A(WrData[5]), .Y(n222) );
  INVX2M U55 ( .A(WrData[6]), .Y(n221) );
  INVX2M U56 ( .A(WrData[7]), .Y(n220) );
  OAI2BB2X1M U57 ( .B0(n15), .B1(n227), .A0N(REG0[0]), .A1N(n15), .Y(n50) );
  OAI2BB2X1M U58 ( .B0(n15), .B1(n226), .A0N(REG0[1]), .A1N(n15), .Y(n51) );
  OAI2BB2X1M U59 ( .B0(n15), .B1(n225), .A0N(REG0[2]), .A1N(n15), .Y(n52) );
  OAI2BB2X1M U60 ( .B0(n15), .B1(n224), .A0N(REG0[3]), .A1N(n15), .Y(n53) );
  OAI2BB2X1M U61 ( .B0(n15), .B1(n223), .A0N(REG0[4]), .A1N(n15), .Y(n54) );
  OAI2BB2X1M U62 ( .B0(n15), .B1(n222), .A0N(REG0[5]), .A1N(n15), .Y(n55) );
  OAI2BB2X1M U63 ( .B0(n15), .B1(n221), .A0N(REG0[6]), .A1N(n15), .Y(n56) );
  OAI2BB2X1M U64 ( .B0(n15), .B1(n220), .A0N(REG0[7]), .A1N(n15), .Y(n57) );
  OAI2BB2X1M U65 ( .B0(n226), .B1(n20), .A0N(REG2[1]), .A1N(n20), .Y(n67) );
  OAI2BB2X1M U66 ( .B0(n225), .B1(n20), .A0N(REG2[2]), .A1N(n20), .Y(n68) );
  OAI2BB2X1M U67 ( .B0(n224), .B1(n20), .A0N(REG2[3]), .A1N(n20), .Y(n69) );
  OAI2BB2X1M U68 ( .B0(n223), .B1(n20), .A0N(REG2[4]), .A1N(n20), .Y(n70) );
  OAI2BB2X1M U69 ( .B0(n222), .B1(n20), .A0N(REG2[5]), .A1N(n20), .Y(n71) );
  OAI2BB2X1M U70 ( .B0(n221), .B1(n20), .A0N(REG2[6]), .A1N(n20), .Y(n72) );
  OAI2BB2X1M U71 ( .B0(n227), .B1(n22), .A0N(REG3[0]), .A1N(n22), .Y(n74) );
  OAI2BB2X1M U72 ( .B0(n226), .B1(n22), .A0N(REG3[1]), .A1N(n22), .Y(n75) );
  OAI2BB2X1M U73 ( .B0(n225), .B1(n22), .A0N(REG3[2]), .A1N(n22), .Y(n76) );
  OAI2BB2X1M U74 ( .B0(n224), .B1(n22), .A0N(REG3[3]), .A1N(n22), .Y(n77) );
  OAI2BB2X1M U75 ( .B0(n223), .B1(n22), .A0N(REG3[4]), .A1N(n22), .Y(n78) );
  OAI2BB2X1M U76 ( .B0(n221), .B1(n22), .A0N(REG3[6]), .A1N(n22), .Y(n80) );
  OAI2BB2X1M U77 ( .B0(n220), .B1(n22), .A0N(REG3[7]), .A1N(n22), .Y(n81) );
  OAI2BB2X1M U78 ( .B0(n227), .B1(n18), .A0N(REG1[0]), .A1N(n18), .Y(n58) );
  OAI2BB2X1M U79 ( .B0(n226), .B1(n18), .A0N(REG1[1]), .A1N(n18), .Y(n59) );
  OAI2BB2X1M U80 ( .B0(n225), .B1(n18), .A0N(REG1[2]), .A1N(n18), .Y(n60) );
  OAI2BB2X1M U81 ( .B0(n224), .B1(n18), .A0N(REG1[3]), .A1N(n18), .Y(n61) );
  OAI2BB2X1M U82 ( .B0(n223), .B1(n18), .A0N(REG1[4]), .A1N(n18), .Y(n62) );
  OAI2BB2X1M U83 ( .B0(n222), .B1(n18), .A0N(REG1[5]), .A1N(n18), .Y(n63) );
  OAI2BB2X1M U84 ( .B0(n221), .B1(n18), .A0N(REG1[6]), .A1N(n18), .Y(n64) );
  OAI2BB2X1M U85 ( .B0(n220), .B1(n18), .A0N(REG1[7]), .A1N(n18), .Y(n65) );
  OAI2BB2X1M U86 ( .B0(n227), .B1(n30), .A0N(\Reg_File[8][0] ), .A1N(n30), .Y(
        n114) );
  OAI2BB2X1M U87 ( .B0(n226), .B1(n30), .A0N(\Reg_File[8][1] ), .A1N(n30), .Y(
        n115) );
  OAI2BB2X1M U88 ( .B0(n225), .B1(n30), .A0N(\Reg_File[8][2] ), .A1N(n30), .Y(
        n116) );
  OAI2BB2X1M U89 ( .B0(n224), .B1(n30), .A0N(\Reg_File[8][3] ), .A1N(n30), .Y(
        n117) );
  OAI2BB2X1M U90 ( .B0(n223), .B1(n30), .A0N(\Reg_File[8][4] ), .A1N(n30), .Y(
        n118) );
  OAI2BB2X1M U91 ( .B0(n222), .B1(n30), .A0N(\Reg_File[8][5] ), .A1N(n30), .Y(
        n119) );
  OAI2BB2X1M U92 ( .B0(n221), .B1(n30), .A0N(\Reg_File[8][6] ), .A1N(n30), .Y(
        n120) );
  OAI2BB2X1M U93 ( .B0(n220), .B1(n30), .A0N(\Reg_File[8][7] ), .A1N(n30), .Y(
        n121) );
  OAI2BB2X1M U94 ( .B0(n227), .B1(n32), .A0N(\Reg_File[9][0] ), .A1N(n32), .Y(
        n122) );
  OAI2BB2X1M U95 ( .B0(n226), .B1(n32), .A0N(\Reg_File[9][1] ), .A1N(n32), .Y(
        n123) );
  OAI2BB2X1M U96 ( .B0(n225), .B1(n32), .A0N(\Reg_File[9][2] ), .A1N(n32), .Y(
        n124) );
  OAI2BB2X1M U97 ( .B0(n224), .B1(n32), .A0N(\Reg_File[9][3] ), .A1N(n32), .Y(
        n125) );
  OAI2BB2X1M U98 ( .B0(n223), .B1(n32), .A0N(\Reg_File[9][4] ), .A1N(n32), .Y(
        n126) );
  OAI2BB2X1M U99 ( .B0(n222), .B1(n32), .A0N(\Reg_File[9][5] ), .A1N(n32), .Y(
        n127) );
  OAI2BB2X1M U100 ( .B0(n221), .B1(n32), .A0N(\Reg_File[9][6] ), .A1N(n32), 
        .Y(n128) );
  OAI2BB2X1M U101 ( .B0(n220), .B1(n32), .A0N(\Reg_File[9][7] ), .A1N(n32), 
        .Y(n129) );
  OAI2BB2X1M U102 ( .B0(n227), .B1(n34), .A0N(\Reg_File[10][0] ), .A1N(n34), 
        .Y(n130) );
  OAI2BB2X1M U103 ( .B0(n226), .B1(n34), .A0N(\Reg_File[10][1] ), .A1N(n34), 
        .Y(n131) );
  OAI2BB2X1M U104 ( .B0(n225), .B1(n34), .A0N(\Reg_File[10][2] ), .A1N(n34), 
        .Y(n132) );
  OAI2BB2X1M U105 ( .B0(n224), .B1(n34), .A0N(\Reg_File[10][3] ), .A1N(n34), 
        .Y(n133) );
  OAI2BB2X1M U106 ( .B0(n223), .B1(n34), .A0N(\Reg_File[10][4] ), .A1N(n34), 
        .Y(n134) );
  OAI2BB2X1M U107 ( .B0(n222), .B1(n34), .A0N(\Reg_File[10][5] ), .A1N(n34), 
        .Y(n135) );
  OAI2BB2X1M U108 ( .B0(n221), .B1(n34), .A0N(\Reg_File[10][6] ), .A1N(n34), 
        .Y(n136) );
  OAI2BB2X1M U109 ( .B0(n220), .B1(n34), .A0N(\Reg_File[10][7] ), .A1N(n34), 
        .Y(n137) );
  OAI2BB2X1M U110 ( .B0(n227), .B1(n35), .A0N(\Reg_File[11][0] ), .A1N(n35), 
        .Y(n138) );
  OAI2BB2X1M U111 ( .B0(n226), .B1(n35), .A0N(\Reg_File[11][1] ), .A1N(n35), 
        .Y(n139) );
  OAI2BB2X1M U112 ( .B0(n225), .B1(n35), .A0N(\Reg_File[11][2] ), .A1N(n35), 
        .Y(n140) );
  OAI2BB2X1M U113 ( .B0(n224), .B1(n35), .A0N(\Reg_File[11][3] ), .A1N(n35), 
        .Y(n141) );
  OAI2BB2X1M U114 ( .B0(n223), .B1(n35), .A0N(\Reg_File[11][4] ), .A1N(n35), 
        .Y(n142) );
  OAI2BB2X1M U115 ( .B0(n222), .B1(n35), .A0N(\Reg_File[11][5] ), .A1N(n35), 
        .Y(n143) );
  OAI2BB2X1M U116 ( .B0(n221), .B1(n35), .A0N(\Reg_File[11][6] ), .A1N(n35), 
        .Y(n144) );
  OAI2BB2X1M U117 ( .B0(n220), .B1(n35), .A0N(\Reg_File[11][7] ), .A1N(n35), 
        .Y(n145) );
  OAI2BB2X1M U118 ( .B0(n227), .B1(n23), .A0N(\Reg_File[4][0] ), .A1N(n23), 
        .Y(n82) );
  OAI2BB2X1M U119 ( .B0(n226), .B1(n23), .A0N(\Reg_File[4][1] ), .A1N(n23), 
        .Y(n83) );
  OAI2BB2X1M U120 ( .B0(n225), .B1(n23), .A0N(\Reg_File[4][2] ), .A1N(n23), 
        .Y(n84) );
  OAI2BB2X1M U121 ( .B0(n224), .B1(n23), .A0N(\Reg_File[4][3] ), .A1N(n23), 
        .Y(n85) );
  OAI2BB2X1M U122 ( .B0(n223), .B1(n23), .A0N(\Reg_File[4][4] ), .A1N(n23), 
        .Y(n86) );
  OAI2BB2X1M U123 ( .B0(n222), .B1(n23), .A0N(\Reg_File[4][5] ), .A1N(n23), 
        .Y(n87) );
  OAI2BB2X1M U124 ( .B0(n221), .B1(n23), .A0N(\Reg_File[4][6] ), .A1N(n23), 
        .Y(n88) );
  OAI2BB2X1M U125 ( .B0(n220), .B1(n23), .A0N(\Reg_File[4][7] ), .A1N(n23), 
        .Y(n89) );
  OAI2BB2X1M U126 ( .B0(n227), .B1(n25), .A0N(\Reg_File[5][0] ), .A1N(n25), 
        .Y(n90) );
  OAI2BB2X1M U127 ( .B0(n226), .B1(n25), .A0N(\Reg_File[5][1] ), .A1N(n25), 
        .Y(n91) );
  OAI2BB2X1M U128 ( .B0(n225), .B1(n25), .A0N(\Reg_File[5][2] ), .A1N(n25), 
        .Y(n92) );
  OAI2BB2X1M U129 ( .B0(n224), .B1(n25), .A0N(\Reg_File[5][3] ), .A1N(n25), 
        .Y(n93) );
  OAI2BB2X1M U130 ( .B0(n223), .B1(n25), .A0N(\Reg_File[5][4] ), .A1N(n25), 
        .Y(n94) );
  OAI2BB2X1M U131 ( .B0(n222), .B1(n25), .A0N(\Reg_File[5][5] ), .A1N(n25), 
        .Y(n95) );
  OAI2BB2X1M U132 ( .B0(n221), .B1(n25), .A0N(\Reg_File[5][6] ), .A1N(n25), 
        .Y(n96) );
  OAI2BB2X1M U133 ( .B0(n220), .B1(n25), .A0N(\Reg_File[5][7] ), .A1N(n25), 
        .Y(n97) );
  OAI2BB2X1M U134 ( .B0(n227), .B1(n26), .A0N(\Reg_File[6][0] ), .A1N(n26), 
        .Y(n98) );
  OAI2BB2X1M U135 ( .B0(n226), .B1(n26), .A0N(\Reg_File[6][1] ), .A1N(n26), 
        .Y(n99) );
  OAI2BB2X1M U136 ( .B0(n225), .B1(n26), .A0N(\Reg_File[6][2] ), .A1N(n26), 
        .Y(n100) );
  OAI2BB2X1M U137 ( .B0(n224), .B1(n26), .A0N(\Reg_File[6][3] ), .A1N(n26), 
        .Y(n101) );
  OAI2BB2X1M U138 ( .B0(n223), .B1(n26), .A0N(\Reg_File[6][4] ), .A1N(n26), 
        .Y(n102) );
  OAI2BB2X1M U139 ( .B0(n222), .B1(n26), .A0N(\Reg_File[6][5] ), .A1N(n26), 
        .Y(n103) );
  OAI2BB2X1M U140 ( .B0(n221), .B1(n26), .A0N(\Reg_File[6][6] ), .A1N(n26), 
        .Y(n104) );
  OAI2BB2X1M U141 ( .B0(n220), .B1(n26), .A0N(\Reg_File[6][7] ), .A1N(n26), 
        .Y(n105) );
  OAI2BB2X1M U142 ( .B0(n227), .B1(n29), .A0N(\Reg_File[7][0] ), .A1N(n29), 
        .Y(n106) );
  OAI2BB2X1M U143 ( .B0(n226), .B1(n29), .A0N(\Reg_File[7][1] ), .A1N(n29), 
        .Y(n107) );
  OAI2BB2X1M U144 ( .B0(n225), .B1(n29), .A0N(\Reg_File[7][2] ), .A1N(n29), 
        .Y(n108) );
  OAI2BB2X1M U145 ( .B0(n224), .B1(n29), .A0N(\Reg_File[7][3] ), .A1N(n29), 
        .Y(n109) );
  OAI2BB2X1M U146 ( .B0(n223), .B1(n29), .A0N(\Reg_File[7][4] ), .A1N(n29), 
        .Y(n110) );
  OAI2BB2X1M U147 ( .B0(n222), .B1(n29), .A0N(\Reg_File[7][5] ), .A1N(n29), 
        .Y(n111) );
  OAI2BB2X1M U148 ( .B0(n221), .B1(n29), .A0N(\Reg_File[7][6] ), .A1N(n29), 
        .Y(n112) );
  OAI2BB2X1M U149 ( .B0(n220), .B1(n29), .A0N(\Reg_File[7][7] ), .A1N(n29), 
        .Y(n113) );
  OAI2BB2X1M U150 ( .B0(n227), .B1(n36), .A0N(\Reg_File[12][0] ), .A1N(n36), 
        .Y(n146) );
  OAI2BB2X1M U151 ( .B0(n226), .B1(n36), .A0N(\Reg_File[12][1] ), .A1N(n36), 
        .Y(n147) );
  OAI2BB2X1M U152 ( .B0(n225), .B1(n36), .A0N(\Reg_File[12][2] ), .A1N(n36), 
        .Y(n148) );
  OAI2BB2X1M U153 ( .B0(n224), .B1(n36), .A0N(\Reg_File[12][3] ), .A1N(n36), 
        .Y(n149) );
  OAI2BB2X1M U154 ( .B0(n223), .B1(n36), .A0N(\Reg_File[12][4] ), .A1N(n36), 
        .Y(n150) );
  OAI2BB2X1M U155 ( .B0(n222), .B1(n36), .A0N(\Reg_File[12][5] ), .A1N(n36), 
        .Y(n151) );
  OAI2BB2X1M U156 ( .B0(n221), .B1(n36), .A0N(\Reg_File[12][6] ), .A1N(n36), 
        .Y(n152) );
  OAI2BB2X1M U157 ( .B0(n220), .B1(n36), .A0N(\Reg_File[12][7] ), .A1N(n36), 
        .Y(n153) );
  OAI2BB2X1M U158 ( .B0(n227), .B1(n37), .A0N(\Reg_File[13][0] ), .A1N(n37), 
        .Y(n154) );
  OAI2BB2X1M U159 ( .B0(n226), .B1(n37), .A0N(\Reg_File[13][1] ), .A1N(n37), 
        .Y(n155) );
  OAI2BB2X1M U160 ( .B0(n225), .B1(n37), .A0N(\Reg_File[13][2] ), .A1N(n37), 
        .Y(n156) );
  OAI2BB2X1M U161 ( .B0(n224), .B1(n37), .A0N(\Reg_File[13][3] ), .A1N(n37), 
        .Y(n157) );
  OAI2BB2X1M U162 ( .B0(n223), .B1(n37), .A0N(\Reg_File[13][4] ), .A1N(n37), 
        .Y(n158) );
  OAI2BB2X1M U163 ( .B0(n222), .B1(n37), .A0N(\Reg_File[13][5] ), .A1N(n37), 
        .Y(n159) );
  OAI2BB2X1M U164 ( .B0(n221), .B1(n37), .A0N(\Reg_File[13][6] ), .A1N(n37), 
        .Y(n160) );
  OAI2BB2X1M U165 ( .B0(n220), .B1(n37), .A0N(\Reg_File[13][7] ), .A1N(n37), 
        .Y(n161) );
  OAI2BB2X1M U166 ( .B0(n227), .B1(n38), .A0N(\Reg_File[14][0] ), .A1N(n38), 
        .Y(n162) );
  OAI2BB2X1M U167 ( .B0(n226), .B1(n38), .A0N(\Reg_File[14][1] ), .A1N(n38), 
        .Y(n163) );
  OAI2BB2X1M U168 ( .B0(n225), .B1(n38), .A0N(\Reg_File[14][2] ), .A1N(n38), 
        .Y(n164) );
  OAI2BB2X1M U169 ( .B0(n224), .B1(n38), .A0N(\Reg_File[14][3] ), .A1N(n38), 
        .Y(n165) );
  OAI2BB2X1M U170 ( .B0(n223), .B1(n38), .A0N(\Reg_File[14][4] ), .A1N(n38), 
        .Y(n166) );
  OAI2BB2X1M U171 ( .B0(n222), .B1(n38), .A0N(\Reg_File[14][5] ), .A1N(n38), 
        .Y(n167) );
  OAI2BB2X1M U172 ( .B0(n221), .B1(n38), .A0N(\Reg_File[14][6] ), .A1N(n38), 
        .Y(n168) );
  OAI2BB2X1M U173 ( .B0(n220), .B1(n38), .A0N(\Reg_File[14][7] ), .A1N(n38), 
        .Y(n169) );
  OAI2BB2X1M U174 ( .B0(n227), .B1(n40), .A0N(\Reg_File[15][0] ), .A1N(n40), 
        .Y(n170) );
  OAI2BB2X1M U175 ( .B0(n226), .B1(n40), .A0N(\Reg_File[15][1] ), .A1N(n40), 
        .Y(n171) );
  OAI2BB2X1M U176 ( .B0(n225), .B1(n40), .A0N(\Reg_File[15][2] ), .A1N(n40), 
        .Y(n172) );
  OAI2BB2X1M U177 ( .B0(n224), .B1(n40), .A0N(\Reg_File[15][3] ), .A1N(n40), 
        .Y(n173) );
  OAI2BB2X1M U178 ( .B0(n223), .B1(n40), .A0N(\Reg_File[15][4] ), .A1N(n40), 
        .Y(n174) );
  OAI2BB2X1M U179 ( .B0(n222), .B1(n40), .A0N(\Reg_File[15][5] ), .A1N(n40), 
        .Y(n175) );
  OAI2BB2X1M U180 ( .B0(n221), .B1(n40), .A0N(\Reg_File[15][6] ), .A1N(n40), 
        .Y(n176) );
  OAI2BB2X1M U181 ( .B0(n220), .B1(n40), .A0N(\Reg_File[15][7] ), .A1N(n40), 
        .Y(n177) );
  NOR2BX2M U182 ( .AN(n13), .B(N14), .Y(n28) );
  OAI2BB2X1M U183 ( .B0(n227), .B1(n20), .A0N(REG2[0]), .A1N(n20), .Y(n66) );
  OAI2BB2X1M U184 ( .B0(n220), .B1(n20), .A0N(REG2[7]), .A1N(n20), .Y(n73) );
  OAI2BB2X1M U185 ( .B0(n222), .B1(n22), .A0N(REG3[5]), .A1N(n22), .Y(n79) );
  MX4X1M U186 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n201), 
        .S1(n199), .Y(n8) );
  MX4X1M U187 ( .A(\Reg_File[4][0] ), .B(\Reg_File[5][0] ), .C(
        \Reg_File[6][0] ), .D(\Reg_File[7][0] ), .S0(N11), .S1(n199), .Y(n3)
         );
  MX4X1M U188 ( .A(\Reg_File[4][1] ), .B(\Reg_File[5][1] ), .C(
        \Reg_File[6][1] ), .D(\Reg_File[7][1] ), .S0(n201), .S1(n199), .Y(n7)
         );
  MX4X1M U189 ( .A(\Reg_File[4][2] ), .B(\Reg_File[5][2] ), .C(
        \Reg_File[6][2] ), .D(\Reg_File[7][2] ), .S0(n201), .S1(N12), .Y(n11)
         );
  MX4X1M U190 ( .A(\Reg_File[4][3] ), .B(\Reg_File[5][3] ), .C(
        \Reg_File[6][3] ), .D(\Reg_File[7][3] ), .S0(n201), .S1(N12), .Y(n180)
         );
  MX4X1M U191 ( .A(\Reg_File[4][4] ), .B(\Reg_File[5][4] ), .C(
        \Reg_File[6][4] ), .D(\Reg_File[7][4] ), .S0(n201), .S1(N12), .Y(n184)
         );
  MX4X1M U192 ( .A(\Reg_File[4][5] ), .B(\Reg_File[5][5] ), .C(
        \Reg_File[6][5] ), .D(\Reg_File[7][5] ), .S0(n202), .S1(N12), .Y(n188)
         );
  MX4X1M U193 ( .A(\Reg_File[4][6] ), .B(\Reg_File[5][6] ), .C(
        \Reg_File[6][6] ), .D(\Reg_File[7][6] ), .S0(n202), .S1(N12), .Y(n192)
         );
  MX4X1M U194 ( .A(\Reg_File[4][7] ), .B(\Reg_File[5][7] ), .C(
        \Reg_File[6][7] ), .D(\Reg_File[7][7] ), .S0(n202), .S1(N12), .Y(n196)
         );
  MX4X1M U195 ( .A(\Reg_File[12][0] ), .B(\Reg_File[13][0] ), .C(
        \Reg_File[14][0] ), .D(\Reg_File[15][0] ), .S0(n202), .S1(n199), .Y(n1) );
  MX4X1M U196 ( .A(\Reg_File[12][2] ), .B(\Reg_File[13][2] ), .C(
        \Reg_File[14][2] ), .D(\Reg_File[15][2] ), .S0(n201), .S1(n199), .Y(n9) );
  MX4X1M U197 ( .A(\Reg_File[12][3] ), .B(\Reg_File[13][3] ), .C(
        \Reg_File[14][3] ), .D(\Reg_File[15][3] ), .S0(n201), .S1(n199), .Y(
        n178) );
  MX4X1M U198 ( .A(\Reg_File[12][4] ), .B(\Reg_File[13][4] ), .C(
        \Reg_File[14][4] ), .D(\Reg_File[15][4] ), .S0(n201), .S1(N12), .Y(
        n182) );
  MX4X1M U199 ( .A(\Reg_File[12][5] ), .B(\Reg_File[13][5] ), .C(
        \Reg_File[14][5] ), .D(\Reg_File[15][5] ), .S0(n202), .S1(n199), .Y(
        n186) );
  MX4X1M U200 ( .A(\Reg_File[12][6] ), .B(\Reg_File[13][6] ), .C(
        \Reg_File[14][6] ), .D(\Reg_File[15][6] ), .S0(n202), .S1(n199), .Y(
        n190) );
  MX4X1M U201 ( .A(\Reg_File[12][7] ), .B(\Reg_File[13][7] ), .C(
        \Reg_File[14][7] ), .D(\Reg_File[15][7] ), .S0(n202), .S1(n199), .Y(
        n194) );
  AND2X2M U202 ( .A(N14), .B(n13), .Y(n39) );
  AO22X1M U203 ( .A0(N43), .A1(n228), .B0(RdData[0]), .B1(n14), .Y(n42) );
  MX4X1M U204 ( .A(n4), .B(n2), .C(n3), .D(n1), .S0(N14), .S1(N13), .Y(N43) );
  MX4X1M U205 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(N11), 
        .S1(n199), .Y(n4) );
  MX4X1M U206 ( .A(\Reg_File[8][0] ), .B(\Reg_File[9][0] ), .C(
        \Reg_File[10][0] ), .D(\Reg_File[11][0] ), .S0(N11), .S1(n199), .Y(n2)
         );
  AO22X1M U207 ( .A0(N42), .A1(n228), .B0(RdData[1]), .B1(n14), .Y(n43) );
  MX4X1M U208 ( .A(n8), .B(n6), .C(n7), .D(n5), .S0(N14), .S1(N13), .Y(N42) );
  MX4X1M U209 ( .A(\Reg_File[8][1] ), .B(\Reg_File[9][1] ), .C(
        \Reg_File[10][1] ), .D(\Reg_File[11][1] ), .S0(N11), .S1(n199), .Y(n6)
         );
  MX4X1M U210 ( .A(\Reg_File[12][1] ), .B(\Reg_File[13][1] ), .C(
        \Reg_File[14][1] ), .D(\Reg_File[15][1] ), .S0(n201), .S1(n199), .Y(n5) );
  AO22X1M U211 ( .A0(N41), .A1(n228), .B0(RdData[2]), .B1(n14), .Y(n44) );
  MX4X1M U212 ( .A(n12), .B(n10), .C(n11), .D(n9), .S0(N14), .S1(N13), .Y(N41)
         );
  MX4X1M U213 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n201), 
        .S1(N12), .Y(n12) );
  MX4X1M U214 ( .A(\Reg_File[8][2] ), .B(\Reg_File[9][2] ), .C(
        \Reg_File[10][2] ), .D(\Reg_File[11][2] ), .S0(n201), .S1(N12), .Y(n10) );
  AO22X1M U215 ( .A0(N40), .A1(n228), .B0(RdData[3]), .B1(n14), .Y(n45) );
  MX4X1M U216 ( .A(n181), .B(n179), .C(n180), .D(n178), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4X1M U217 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n201), 
        .S1(N12), .Y(n181) );
  MX4X1M U218 ( .A(\Reg_File[8][3] ), .B(\Reg_File[9][3] ), .C(
        \Reg_File[10][3] ), .D(\Reg_File[11][3] ), .S0(n201), .S1(N12), .Y(
        n179) );
  AO22X1M U219 ( .A0(N39), .A1(n228), .B0(RdData[4]), .B1(n14), .Y(n46) );
  MX4X1M U220 ( .A(n185), .B(n183), .C(n184), .D(n182), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4X1M U221 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n202), 
        .S1(N12), .Y(n185) );
  MX4X1M U222 ( .A(\Reg_File[8][4] ), .B(\Reg_File[9][4] ), .C(
        \Reg_File[10][4] ), .D(\Reg_File[11][4] ), .S0(n201), .S1(N12), .Y(
        n183) );
  AO22X1M U223 ( .A0(N38), .A1(n228), .B0(RdData[5]), .B1(n14), .Y(n47) );
  MX4X1M U224 ( .A(n189), .B(n187), .C(n188), .D(n186), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4X1M U225 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n202), 
        .S1(N12), .Y(n189) );
  MX4X1M U226 ( .A(\Reg_File[8][5] ), .B(\Reg_File[9][5] ), .C(
        \Reg_File[10][5] ), .D(\Reg_File[11][5] ), .S0(n202), .S1(N12), .Y(
        n187) );
  AO22X1M U227 ( .A0(N37), .A1(n228), .B0(RdData[6]), .B1(n14), .Y(n48) );
  MX4X1M U228 ( .A(n193), .B(n191), .C(n192), .D(n190), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U229 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(n202), 
        .S1(N12), .Y(n193) );
  MX4X1M U230 ( .A(\Reg_File[8][6] ), .B(\Reg_File[9][6] ), .C(
        \Reg_File[10][6] ), .D(\Reg_File[11][6] ), .S0(n202), .S1(N12), .Y(
        n191) );
  AO22X1M U231 ( .A0(N36), .A1(n228), .B0(RdData[7]), .B1(n14), .Y(n49) );
  MX4X1M U232 ( .A(n197), .B(n195), .C(n196), .D(n194), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U233 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n202), 
        .S1(N12), .Y(n197) );
  MX4X1M U234 ( .A(\Reg_File[8][7] ), .B(\Reg_File[9][7] ), .C(
        \Reg_File[10][7] ), .D(\Reg_File[11][7] ), .S0(n202), .S1(N12), .Y(
        n195) );
  AO21XLM U235 ( .A0(RdData_Valid), .A1(n13), .B0(n228), .Y(n41) );
  INVX2M U236 ( .A(N11), .Y(n203) );
  AND2X2M U237 ( .A(N13), .B(n204), .Y(n24) );
  AND2X2M U238 ( .A(N13), .B(n199), .Y(n27) );
  INVX2M U239 ( .A(N12), .Y(n204) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4_DW_div_uns_0 ( a, b, quotient, remainder, 
        divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/SumTmp[7][0] , \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] ,
         \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] ,
         \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] ,
         \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] ,
         \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] ,
         \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] ,
         \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] ,
         \u_div/CryTmp[3][1] , \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] ,
         \u_div/CryTmp[3][4] , \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] ,
         \u_div/CryTmp[6][1] , \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] ,
         \u_div/PartRem[1][1] , \u_div/PartRem[1][2] , \u_div/PartRem[1][3] ,
         \u_div/PartRem[1][4] , \u_div/PartRem[1][5] , \u_div/PartRem[1][6] ,
         \u_div/PartRem[1][7] , \u_div/PartRem[2][1] , \u_div/PartRem[2][2] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[3][2] ,
         \u_div/PartRem[3][3] , \u_div/PartRem[3][4] , \u_div/PartRem[3][5] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[5][1] , \u_div/PartRem[5][2] ,
         \u_div/PartRem[5][3] , \u_div/PartRem[6][1] , \u_div/PartRem[6][2] ,
         \u_div/PartRem[7][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21;

  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n13), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n15), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n16), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n17), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n14), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n11), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n17), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n16), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n17), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n17), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n17), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n17), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n17), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n13), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n12), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n15), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n14), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n14), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n13), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n15), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n16), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n14), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n15), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n15), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n16), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n16), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n16), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n12), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  INVX2M U1 ( .A(b[0]), .Y(n18) );
  XNOR2X2M U2 ( .A(n18), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U3 ( .A(n18), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U4 ( .A(n18), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U5 ( .A(n18), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U6 ( .A(n18), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U7 ( .A(n18), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  XNOR2X2M U8 ( .A(n18), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  OR2X2M U9 ( .A(n18), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  INVX2M U10 ( .A(b[1]), .Y(n17) );
  NAND2X2M U11 ( .A(n3), .B(n4), .Y(\u_div/CryTmp[5][1] ) );
  INVX2M U12 ( .A(a[5]), .Y(n4) );
  INVX2M U13 ( .A(n18), .Y(n3) );
  NAND2X2M U14 ( .A(n5), .B(n6), .Y(\u_div/CryTmp[4][1] ) );
  INVX2M U15 ( .A(a[4]), .Y(n6) );
  INVX2M U16 ( .A(n18), .Y(n5) );
  NAND2X2M U17 ( .A(n5), .B(n7), .Y(\u_div/CryTmp[3][1] ) );
  INVX2M U18 ( .A(a[3]), .Y(n7) );
  NAND2X2M U19 ( .A(n5), .B(n8), .Y(\u_div/CryTmp[2][1] ) );
  INVX2M U20 ( .A(a[2]), .Y(n8) );
  NAND2X2M U21 ( .A(n5), .B(n9), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U22 ( .A(a[1]), .Y(n9) );
  NAND2X2M U23 ( .A(n5), .B(n10), .Y(\u_div/CryTmp[0][1] ) );
  NAND2X2M U24 ( .A(n1), .B(n2), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U25 ( .A(a[6]), .Y(n2) );
  INVX2M U26 ( .A(n18), .Y(n1) );
  INVX2M U27 ( .A(b[6]), .Y(n12) );
  INVX2M U28 ( .A(a[0]), .Y(n10) );
  INVX2M U29 ( .A(b[7]), .Y(n11) );
  INVX2M U30 ( .A(b[2]), .Y(n16) );
  INVX2M U31 ( .A(b[3]), .Y(n15) );
  INVX2M U32 ( .A(b[4]), .Y(n14) );
  INVX2M U33 ( .A(b[5]), .Y(n13) );
  CLKMX2X2M U34 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U37 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U38 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U39 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U40 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U46 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U47 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U49 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U51 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U52 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U53 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U54 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U55 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U56 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U58 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U59 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U60 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U61 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U62 ( .A(\u_div/CryTmp[7][1] ), .B(n19), .C(n17), .D(n16), .Y(
        quotient[7]) );
  AND3X1M U63 ( .A(n19), .B(n16), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U64 ( .A(\u_div/CryTmp[5][3] ), .B(n19), .Y(quotient[5]) );
  AND2X1M U65 ( .A(n20), .B(n15), .Y(n19) );
  AND2X1M U66 ( .A(\u_div/CryTmp[4][4] ), .B(n20), .Y(quotient[4]) );
  AND3X1M U67 ( .A(n21), .B(n14), .C(n13), .Y(n20) );
  AND3X1M U68 ( .A(n21), .B(n13), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  AND2X1M U69 ( .A(\u_div/CryTmp[2][6] ), .B(n21), .Y(quotient[2]) );
  NOR2X1M U70 ( .A(b[6]), .B(b[7]), .Y(n21) );
  AND2X1M U71 ( .A(\u_div/CryTmp[1][7] ), .B(n11), .Y(quotient[1]) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  INVX2M U1 ( .A(B[6]), .Y(n3) );
  INVX2M U2 ( .A(B[1]), .Y(n8) );
  NAND2X2M U3 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U4 ( .A(A[0]), .Y(n1) );
  INVX2M U5 ( .A(B[7]), .Y(n2) );
  XNOR2X2M U6 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U7 ( .A(B[0]), .Y(n9) );
  INVX2M U8 ( .A(B[2]), .Y(n7) );
  INVX2M U9 ( .A(B[3]), .Y(n6) );
  INVX2M U10 ( .A(B[4]), .Y(n5) );
  INVX2M U11 ( .A(B[5]), .Y(n4) );
  CLKINVX1M U12 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [8:1] carry;

  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  CLKXOR2X2M U2 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4_DW01_add_1 ( A, B, CI, SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n1, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27;

  AOI21BX2M U2 ( .A0(n18), .A1(A[12]), .B0N(n19), .Y(n1) );
  NAND2X2M U3 ( .A(A[7]), .B(B[7]), .Y(n15) );
  XNOR2X2M U4 ( .A(B[13]), .B(n1), .Y(SUM[13]) );
  XNOR2X2M U5 ( .A(A[7]), .B(n8), .Y(SUM[7]) );
  INVX2M U6 ( .A(B[7]), .Y(n8) );
  INVX2M U7 ( .A(A[6]), .Y(n9) );
  INVX2M U8 ( .A(n9), .Y(SUM[6]) );
  BUFX2M U9 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U10 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U11 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U12 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U13 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U14 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U15 ( .A(n10), .B(n11), .Y(SUM[9]) );
  NOR2X1M U16 ( .A(n12), .B(n13), .Y(n11) );
  CLKXOR2X2M U17 ( .A(n14), .B(n15), .Y(SUM[8]) );
  NAND2BX1M U18 ( .AN(n16), .B(n17), .Y(n14) );
  OAI21X1M U19 ( .A0(A[12]), .A1(n18), .B0(B[12]), .Y(n19) );
  XOR3XLM U20 ( .A(B[12]), .B(A[12]), .C(n18), .Y(SUM[12]) );
  OAI21BX1M U21 ( .A0(n20), .A1(n21), .B0N(n22), .Y(n18) );
  XNOR2X1M U22 ( .A(n21), .B(n23), .Y(SUM[11]) );
  NOR2X1M U23 ( .A(n22), .B(n20), .Y(n23) );
  NOR2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n20) );
  AND2X1M U25 ( .A(B[11]), .B(A[11]), .Y(n22) );
  OA21X1M U26 ( .A0(n24), .A1(n25), .B0(n26), .Y(n21) );
  CLKXOR2X2M U27 ( .A(n27), .B(n25), .Y(SUM[10]) );
  AOI2BB1X1M U28 ( .A0N(n10), .A1N(n13), .B0(n12), .Y(n25) );
  AND2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n12) );
  NOR2X1M U30 ( .A(B[9]), .B(A[9]), .Y(n13) );
  OA21X1M U31 ( .A0(n15), .A1(n16), .B0(n17), .Y(n10) );
  CLKNAND2X2M U32 ( .A(B[8]), .B(A[8]), .Y(n17) );
  NOR2X1M U33 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NAND2BX1M U34 ( .AN(n24), .B(n26), .Y(n27) );
  CLKNAND2X2M U35 ( .A(B[10]), .B(A[10]), .Y(n26) );
  NOR2X1M U36 ( .A(B[10]), .B(A[10]), .Y(n24) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][6] , \CARRYB[7][5] ,
         \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] , \CARRYB[7][1] ,
         \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] , \CARRYB[6][4] ,
         \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] , \CARRYB[6][0] ,
         \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] , \CARRYB[5][3] ,
         \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][6] ,
         \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] , \CARRYB[3][5] ,
         \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] , \CARRYB[3][1] ,
         \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] , \CARRYB[2][4] ,
         \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] ,
         \SUMB[7][6] , \SUMB[7][5] , \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] ,
         \SUMB[7][1] , \SUMB[7][0] , \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] ,
         \SUMB[6][3] , \SUMB[6][2] , \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] ,
         \SUMB[5][4] , \SUMB[5][3] , \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] ,
         \SUMB[4][5] , \SUMB[4][4] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][6] , \SUMB[3][5] , \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] ,
         \SUMB[3][1] , \SUMB[2][6] , \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] ,
         \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] ,
         \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] , \A1[12] , \A1[11] ,
         \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39;

  ALU_DATAWIDTH8_FUN_WIDTH4_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , 
        \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , 
        \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({n10, n16, n15, n14, n13, n11, 
        n12, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n6), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n9), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n8), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n3), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n7), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  AND2X2M U2 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  INVX2M U10 ( .A(\ab[0][6] ), .Y(n22) );
  INVX2M U11 ( .A(\ab[0][7] ), .Y(n23) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  CLKXOR2X2M U13 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  INVX2M U14 ( .A(\ab[0][3] ), .Y(n19) );
  INVX2M U15 ( .A(\ab[0][4] ), .Y(n20) );
  INVX2M U16 ( .A(\ab[0][5] ), .Y(n21) );
  XNOR2X2M U17 ( .A(\ab[1][2] ), .B(n19), .Y(\SUMB[1][2] ) );
  AND2X2M U18 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  AND2X2M U19 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U20 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U21 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U22 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  CLKXOR2X2M U23 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U24 ( .A(\ab[0][2] ), .Y(n18) );
  AND2X2M U25 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n13) );
  AND2X2M U26 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U27 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  XNOR2X2M U28 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U29 ( .A(\SUMB[7][1] ), .Y(n17) );
  AND2X2M U30 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  CLKXOR2X2M U31 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  XNOR2X2M U32 ( .A(\ab[1][4] ), .B(n21), .Y(\SUMB[1][4] ) );
  XNOR2X2M U33 ( .A(\ab[1][5] ), .B(n22), .Y(\SUMB[1][5] ) );
  XNOR2X2M U34 ( .A(\ab[1][6] ), .B(n23), .Y(\SUMB[1][6] ) );
  XNOR2X2M U35 ( .A(\ab[1][3] ), .B(n20), .Y(\SUMB[1][3] ) );
  INVX2M U36 ( .A(A[1]), .Y(n38) );
  INVX2M U37 ( .A(A[0]), .Y(n39) );
  INVX2M U38 ( .A(B[6]), .Y(n25) );
  INVX2M U39 ( .A(B[7]), .Y(n24) );
  XNOR2X2M U40 ( .A(\ab[1][1] ), .B(n18), .Y(\SUMB[1][1] ) );
  INVX2M U41 ( .A(A[2]), .Y(n37) );
  INVX2M U42 ( .A(A[3]), .Y(n36) );
  INVX2M U43 ( .A(A[4]), .Y(n35) );
  INVX2M U44 ( .A(B[1]), .Y(n30) );
  INVX2M U45 ( .A(A[6]), .Y(n33) );
  INVX2M U46 ( .A(A[7]), .Y(n32) );
  INVX2M U47 ( .A(A[5]), .Y(n34) );
  INVX2M U48 ( .A(B[3]), .Y(n28) );
  INVX2M U49 ( .A(B[5]), .Y(n26) );
  INVX2M U50 ( .A(B[4]), .Y(n27) );
  INVX2M U51 ( .A(B[0]), .Y(n31) );
  INVX2M U52 ( .A(B[2]), .Y(n29) );
  NOR2X1M U54 ( .A(n32), .B(n24), .Y(\ab[7][7] ) );
  NOR2X1M U55 ( .A(n32), .B(n25), .Y(\ab[7][6] ) );
  NOR2X1M U56 ( .A(n32), .B(n26), .Y(\ab[7][5] ) );
  NOR2X1M U57 ( .A(n32), .B(n27), .Y(\ab[7][4] ) );
  NOR2X1M U58 ( .A(n32), .B(n28), .Y(\ab[7][3] ) );
  NOR2X1M U59 ( .A(n32), .B(n29), .Y(\ab[7][2] ) );
  NOR2X1M U60 ( .A(n32), .B(n30), .Y(\ab[7][1] ) );
  NOR2X1M U61 ( .A(n32), .B(n31), .Y(\ab[7][0] ) );
  NOR2X1M U62 ( .A(n24), .B(n33), .Y(\ab[6][7] ) );
  NOR2X1M U63 ( .A(n25), .B(n33), .Y(\ab[6][6] ) );
  NOR2X1M U64 ( .A(n26), .B(n33), .Y(\ab[6][5] ) );
  NOR2X1M U65 ( .A(n27), .B(n33), .Y(\ab[6][4] ) );
  NOR2X1M U66 ( .A(n28), .B(n33), .Y(\ab[6][3] ) );
  NOR2X1M U67 ( .A(n29), .B(n33), .Y(\ab[6][2] ) );
  NOR2X1M U68 ( .A(n30), .B(n33), .Y(\ab[6][1] ) );
  NOR2X1M U69 ( .A(n31), .B(n33), .Y(\ab[6][0] ) );
  NOR2X1M U70 ( .A(n24), .B(n34), .Y(\ab[5][7] ) );
  NOR2X1M U71 ( .A(n25), .B(n34), .Y(\ab[5][6] ) );
  NOR2X1M U72 ( .A(n26), .B(n34), .Y(\ab[5][5] ) );
  NOR2X1M U73 ( .A(n27), .B(n34), .Y(\ab[5][4] ) );
  NOR2X1M U74 ( .A(n28), .B(n34), .Y(\ab[5][3] ) );
  NOR2X1M U75 ( .A(n29), .B(n34), .Y(\ab[5][2] ) );
  NOR2X1M U76 ( .A(n30), .B(n34), .Y(\ab[5][1] ) );
  NOR2X1M U77 ( .A(n31), .B(n34), .Y(\ab[5][0] ) );
  NOR2X1M U78 ( .A(n24), .B(n35), .Y(\ab[4][7] ) );
  NOR2X1M U79 ( .A(n25), .B(n35), .Y(\ab[4][6] ) );
  NOR2X1M U80 ( .A(n26), .B(n35), .Y(\ab[4][5] ) );
  NOR2X1M U81 ( .A(n27), .B(n35), .Y(\ab[4][4] ) );
  NOR2X1M U82 ( .A(n28), .B(n35), .Y(\ab[4][3] ) );
  NOR2X1M U83 ( .A(n29), .B(n35), .Y(\ab[4][2] ) );
  NOR2X1M U84 ( .A(n30), .B(n35), .Y(\ab[4][1] ) );
  NOR2X1M U85 ( .A(n31), .B(n35), .Y(\ab[4][0] ) );
  NOR2X1M U86 ( .A(n24), .B(n36), .Y(\ab[3][7] ) );
  NOR2X1M U87 ( .A(n25), .B(n36), .Y(\ab[3][6] ) );
  NOR2X1M U88 ( .A(n26), .B(n36), .Y(\ab[3][5] ) );
  NOR2X1M U89 ( .A(n27), .B(n36), .Y(\ab[3][4] ) );
  NOR2X1M U90 ( .A(n28), .B(n36), .Y(\ab[3][3] ) );
  NOR2X1M U91 ( .A(n29), .B(n36), .Y(\ab[3][2] ) );
  NOR2X1M U92 ( .A(n30), .B(n36), .Y(\ab[3][1] ) );
  NOR2X1M U93 ( .A(n31), .B(n36), .Y(\ab[3][0] ) );
  NOR2X1M U94 ( .A(n24), .B(n37), .Y(\ab[2][7] ) );
  NOR2X1M U95 ( .A(n25), .B(n37), .Y(\ab[2][6] ) );
  NOR2X1M U96 ( .A(n26), .B(n37), .Y(\ab[2][5] ) );
  NOR2X1M U97 ( .A(n27), .B(n37), .Y(\ab[2][4] ) );
  NOR2X1M U98 ( .A(n28), .B(n37), .Y(\ab[2][3] ) );
  NOR2X1M U99 ( .A(n29), .B(n37), .Y(\ab[2][2] ) );
  NOR2X1M U100 ( .A(n30), .B(n37), .Y(\ab[2][1] ) );
  NOR2X1M U101 ( .A(n31), .B(n37), .Y(\ab[2][0] ) );
  NOR2X1M U102 ( .A(n24), .B(n38), .Y(\ab[1][7] ) );
  NOR2X1M U103 ( .A(n25), .B(n38), .Y(\ab[1][6] ) );
  NOR2X1M U104 ( .A(n26), .B(n38), .Y(\ab[1][5] ) );
  NOR2X1M U105 ( .A(n27), .B(n38), .Y(\ab[1][4] ) );
  NOR2X1M U106 ( .A(n28), .B(n38), .Y(\ab[1][3] ) );
  NOR2X1M U107 ( .A(n29), .B(n38), .Y(\ab[1][2] ) );
  NOR2X1M U108 ( .A(n30), .B(n38), .Y(\ab[1][1] ) );
  NOR2X1M U109 ( .A(n31), .B(n38), .Y(\ab[1][0] ) );
  NOR2X1M U110 ( .A(n24), .B(n39), .Y(\ab[0][7] ) );
  NOR2X1M U111 ( .A(n25), .B(n39), .Y(\ab[0][6] ) );
  NOR2X1M U112 ( .A(n26), .B(n39), .Y(\ab[0][5] ) );
  NOR2X1M U113 ( .A(n27), .B(n39), .Y(\ab[0][4] ) );
  NOR2X1M U114 ( .A(n28), .B(n39), .Y(\ab[0][3] ) );
  NOR2X1M U115 ( .A(n29), .B(n39), .Y(\ab[0][2] ) );
  NOR2X1M U116 ( .A(n30), .B(n39), .Y(\ab[0][1] ) );
  NOR2X1M U117 ( .A(n31), .B(n39), .Y(PRODUCT[0]) );
endmodule


module ALU_DATAWIDTH8_FUN_WIDTH4 ( A, B, ALU_FUN, Enable, CLK, RST, ALU_OUT, 
        OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input Enable, CLK, RST;
  output OUT_VALID;
  wire   N93, N94, N95, N96, N97, N98, N99, N100, N101, N102, N103, N104, N105,
         N106, N107, N108, N109, N110, N111, N112, N113, N114, N115, N116,
         N117, N118, N119, N120, N121, N122, N123, N124, N125, N126, N129,
         N130, N131, N132, N133, N134, N135, N136, N177, N178, N179, N196,
         N197, N198, N199, N200, N201, N202, N203, N204, N205, N206, N207,
         N208, N209, N210, N211, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71,
         n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85,
         n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99,
         n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152;

  ALU_DATAWIDTH8_FUN_WIDTH4_DW_div_uns_0 div_28 ( .a({n15, n14, n13, n12, n11, 
        n10, n9, n8}), .b({n7, n6, B[5:2], n5, B[0]}), .quotient({N136, N135, 
        N134, N133, N132, N131, N130, N129}) );
  ALU_DATAWIDTH8_FUN_WIDTH4_DW01_sub_0 sub_24 ( .A({1'b0, n15, n14, n13, n12, 
        n11, n10, n9, n8}), .B({1'b0, n7, n6, B[5:2], n5, B[0]}), .CI(1'b0), 
        .DIFF({N110, N109, N108, N107, N106, N105, N104, N103, N102}) );
  ALU_DATAWIDTH8_FUN_WIDTH4_DW01_add_0 add_22 ( .A({1'b0, n15, n14, n13, n12, 
        n11, n10, n9, n8}), .B({1'b0, n7, n6, B[5:2], n5, B[0]}), .CI(1'b0), 
        .SUM({N101, N100, N99, N98, N97, N96, N95, N94, N93}) );
  ALU_DATAWIDTH8_FUN_WIDTH4_DW02_mult_0 mult_26 ( .A({n15, n14, n13, n12, n11, 
        n10, n9, n8}), .B({n7, n6, B[5:2], n5, B[0]}), .TC(1'b0), .PRODUCT({
        N126, N125, N124, N123, N122, N121, N120, N119, N118, N117, N116, N115, 
        N114, N113, N112, N111}) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(N203), .CK(CLK), .RN(RST), .Q(ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(N202), .CK(CLK), .RN(RST), .Q(ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(N201), .CK(CLK), .RN(RST), .Q(ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(N200), .CK(CLK), .RN(RST), .Q(ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(N199), .CK(CLK), .RN(RST), .Q(ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(N198), .CK(CLK), .RN(RST), .Q(ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[1]  ( .D(N197), .CK(CLK), .RN(RST), .Q(ALU_OUT[1]) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(N211), .CK(CLK), .RN(RST), .Q(ALU_OUT[15])
         );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(N210), .CK(CLK), .RN(RST), .Q(ALU_OUT[14])
         );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(N209), .CK(CLK), .RN(RST), .Q(ALU_OUT[13])
         );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(N208), .CK(CLK), .RN(RST), .Q(ALU_OUT[12])
         );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(N207), .CK(CLK), .RN(RST), .Q(ALU_OUT[11])
         );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(N206), .CK(CLK), .RN(RST), .Q(ALU_OUT[10])
         );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(N205), .CK(CLK), .RN(RST), .Q(ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(N204), .CK(CLK), .RN(RST), .Q(ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[0]  ( .D(N196), .CK(CLK), .RN(RST), .Q(ALU_OUT[0]) );
  DFFRQX2M OUT_VALID_reg ( .D(Enable), .CK(CLK), .RN(RST), .Q(OUT_VALID) );
  BUFX2M U3 ( .A(A[7]), .Y(n15) );
  BUFX2M U4 ( .A(A[6]), .Y(n14) );
  BUFX2M U5 ( .A(A[1]), .Y(n9) );
  INVX2M U8 ( .A(n54), .Y(n137) );
  INVX2M U9 ( .A(n91), .Y(n136) );
  INVX2M U10 ( .A(n48), .Y(n135) );
  INVX2M U11 ( .A(n43), .Y(n133) );
  OAI2BB1X2M U12 ( .A0N(N125), .A1N(n35), .B0(n36), .Y(N210) );
  OAI2BB1X2M U13 ( .A0N(N126), .A1N(n35), .B0(n36), .Y(N211) );
  OAI2BB1X2M U14 ( .A0N(N122), .A1N(n35), .B0(n36), .Y(N207) );
  OAI2BB1X2M U15 ( .A0N(N123), .A1N(n35), .B0(n36), .Y(N208) );
  OAI2BB1X2M U16 ( .A0N(N124), .A1N(n35), .B0(n36), .Y(N209) );
  OAI2BB1X2M U17 ( .A0N(N120), .A1N(n35), .B0(n36), .Y(N205) );
  OAI2BB1X2M U18 ( .A0N(N121), .A1N(n35), .B0(n36), .Y(N206) );
  OAI21X2M U19 ( .A0(n3), .A1(n112), .B0(n111), .Y(n53) );
  NOR2X2M U20 ( .A(n102), .B(n3), .Y(n54) );
  OAI2B1X2M U21 ( .A1N(n110), .A0(n102), .B0(n111), .Y(n91) );
  NAND2X2M U22 ( .A(n139), .B(n110), .Y(n48) );
  INVX2M U23 ( .A(n51), .Y(n138) );
  INVX2M U24 ( .A(n112), .Y(n139) );
  NOR2BX2M U25 ( .AN(n113), .B(n3), .Y(n42) );
  NOR2BX2M U26 ( .AN(n38), .B(n142), .Y(n35) );
  NAND2X2M U27 ( .A(n113), .B(n110), .Y(n43) );
  OAI2BB2X1M U28 ( .B0(n146), .B1(n48), .A0N(N118), .A1N(n38), .Y(n47) );
  NOR3BX2M U29 ( .AN(n4), .B(n102), .C(ALU_FUN[0]), .Y(n41) );
  NOR3BX2M U30 ( .AN(n4), .B(n141), .C(n112), .Y(n58) );
  OAI2B11X2M U31 ( .A1N(N110), .A0(n43), .B0(n137), .C0(n136), .Y(n37) );
  NOR2X2M U32 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n113) );
  NOR2X2M U33 ( .A(n141), .B(n4), .Y(n110) );
  NAND3X2M U34 ( .A(n113), .B(n141), .C(n4), .Y(n51) );
  NAND2X2M U35 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n102) );
  NAND2X2M U36 ( .A(ALU_FUN[2]), .B(n140), .Y(n112) );
  NAND2X2M U37 ( .A(Enable), .B(n37), .Y(n36) );
  INVX2M U38 ( .A(ALU_FUN[0]), .Y(n141) );
  INVX2M U39 ( .A(ALU_FUN[1]), .Y(n140) );
  NAND3X2M U40 ( .A(n113), .B(ALU_FUN[0]), .C(n4), .Y(n111) );
  OR2X2M U41 ( .A(n4), .B(ALU_FUN[0]), .Y(n3) );
  AND4X2M U42 ( .A(N179), .B(n139), .C(n4), .D(n141), .Y(n101) );
  NOR3X2M U43 ( .A(n3), .B(ALU_FUN[2]), .C(n140), .Y(n38) );
  INVX2M U44 ( .A(Enable), .Y(n142) );
  AOI31X2M U45 ( .A0(n103), .A1(n104), .A2(n105), .B0(n142), .Y(N196) );
  AOI22X1M U46 ( .A0(N102), .A1(n133), .B0(N93), .B1(n42), .Y(n103) );
  AOI222X1M U47 ( .A0(N111), .A1(n38), .B0(n54), .B1(n152), .C0(n8), .C1(n135), 
        .Y(n104) );
  AOI211X2M U48 ( .A0(n9), .A1(n58), .B0(n106), .C0(n107), .Y(n105) );
  OAI2BB1X2M U49 ( .A0N(N129), .A1N(n49), .B0(n114), .Y(n106) );
  AOI31X2M U50 ( .A0(N177), .A1(n4), .A2(n115), .B0(n101), .Y(n114) );
  NOR3X2M U51 ( .A(n140), .B(ALU_FUN[2]), .C(ALU_FUN[0]), .Y(n115) );
  AOI31X2M U52 ( .A0(n92), .A1(n93), .A2(n94), .B0(n142), .Y(N197) );
  AOI222X1M U53 ( .A0(N94), .A1(n42), .B0(N112), .B1(n38), .C0(N103), .C1(n133), .Y(n92) );
  AOI222X1M U54 ( .A0(n9), .A1(n135), .B0(n10), .B1(n58), .C0(n54), .C1(n126), 
        .Y(n93) );
  AOI211X2M U55 ( .A0(n8), .A1(n41), .B0(n95), .C0(n96), .Y(n94) );
  OAI2BB1X2M U56 ( .A0N(N130), .A1N(n49), .B0(n99), .Y(n95) );
  AOI31X2M U57 ( .A0(N178), .A1(n4), .A2(n100), .B0(n101), .Y(n99) );
  NOR3X2M U58 ( .A(n141), .B(ALU_FUN[2]), .C(n140), .Y(n100) );
  AOI31X2M U59 ( .A0(n84), .A1(n85), .A2(n86), .B0(n142), .Y(N198) );
  AOI22X1M U60 ( .A0(N104), .A1(n133), .B0(N95), .B1(n42), .Y(n84) );
  AOI222X1M U61 ( .A0(N113), .A1(n38), .B0(n54), .B1(n151), .C0(n10), .C1(n135), .Y(n85) );
  AOI221XLM U62 ( .A0(n9), .A1(n41), .B0(n11), .B1(n58), .C0(n87), .Y(n86) );
  AOI31X2M U63 ( .A0(n77), .A1(n78), .A2(n79), .B0(n142), .Y(N199) );
  AOI22X1M U64 ( .A0(N105), .A1(n133), .B0(N96), .B1(n42), .Y(n77) );
  AOI222X1M U65 ( .A0(N114), .A1(n38), .B0(n54), .B1(n150), .C0(n11), .C1(n135), .Y(n78) );
  AOI221XLM U66 ( .A0(n10), .A1(n41), .B0(n12), .B1(n58), .C0(n80), .Y(n79) );
  AOI31X2M U67 ( .A0(n70), .A1(n71), .A2(n72), .B0(n142), .Y(N200) );
  AOI22X1M U68 ( .A0(N106), .A1(n133), .B0(N97), .B1(n42), .Y(n70) );
  AOI222X1M U69 ( .A0(N115), .A1(n38), .B0(n54), .B1(n149), .C0(n12), .C1(n135), .Y(n71) );
  AOI221XLM U70 ( .A0(n11), .A1(n41), .B0(n58), .B1(n13), .C0(n73), .Y(n72) );
  AOI31X2M U71 ( .A0(n63), .A1(n64), .A2(n65), .B0(n142), .Y(N201) );
  AOI22X1M U72 ( .A0(N107), .A1(n133), .B0(N98), .B1(n42), .Y(n63) );
  AOI222X1M U73 ( .A0(N116), .A1(n38), .B0(n54), .B1(n148), .C0(n13), .C1(n135), .Y(n64) );
  AOI221XLM U74 ( .A0(n12), .A1(n41), .B0(n58), .B1(n14), .C0(n66), .Y(n65) );
  AOI31X2M U75 ( .A0(n55), .A1(n56), .A2(n57), .B0(n142), .Y(N202) );
  AOI22X1M U76 ( .A0(N108), .A1(n133), .B0(N99), .B1(n42), .Y(n55) );
  AOI221XLM U77 ( .A0(n13), .A1(n41), .B0(n58), .B1(n15), .C0(n59), .Y(n57) );
  AOI222X1M U78 ( .A0(N117), .A1(n38), .B0(n54), .B1(n147), .C0(n135), .C1(n14), .Y(n56) );
  AOI31X2M U79 ( .A0(n44), .A1(n45), .A2(n46), .B0(n142), .Y(N203) );
  AOI22X1M U80 ( .A0(n14), .A1(n41), .B0(n54), .B1(n146), .Y(n44) );
  AOI222X1M U81 ( .A0(n7), .A1(n134), .B0(N136), .B1(n49), .C0(n50), .C1(n143), 
        .Y(n45) );
  AOI221XLM U82 ( .A0(N109), .A1(n133), .B0(N100), .B1(n42), .C0(n47), .Y(n46)
         );
  AOI21X2M U83 ( .A0(n39), .A1(n40), .B0(n142), .Y(N204) );
  AOI21X2M U84 ( .A0(N101), .A1(n42), .B0(n37), .Y(n39) );
  AOI22X1M U85 ( .A0(n15), .A1(n41), .B0(N119), .B1(n38), .Y(n40) );
  INVX2M U86 ( .A(n6), .Y(n132) );
  INVX2M U87 ( .A(n52), .Y(n134) );
  AOI221XLM U88 ( .A0(n53), .A1(n15), .B0(n146), .B1(n138), .C0(n135), .Y(n52)
         );
  OAI221X1M U89 ( .A0(n10), .A1(n136), .B0(n51), .B1(n151), .C0(n137), .Y(n90)
         );
  OAI221X1M U90 ( .A0(n11), .A1(n136), .B0(n51), .B1(n150), .C0(n137), .Y(n83)
         );
  OAI221X1M U91 ( .A0(n12), .A1(n136), .B0(n51), .B1(n149), .C0(n137), .Y(n76)
         );
  OAI221X1M U92 ( .A0(n13), .A1(n136), .B0(n51), .B1(n148), .C0(n137), .Y(n69)
         );
  OAI221X1M U93 ( .A0(n14), .A1(n136), .B0(n51), .B1(n147), .C0(n137), .Y(n62)
         );
  OAI221X1M U94 ( .A0(n15), .A1(n136), .B0(n146), .B1(n51), .C0(n137), .Y(n50)
         );
  OAI2B2X1M U95 ( .A1N(n5), .A0(n97), .B0(n5), .B1(n98), .Y(n96) );
  AOI221XLM U96 ( .A0(n138), .A1(n126), .B0(n9), .B1(n53), .C0(n135), .Y(n97)
         );
  AOI221XLM U97 ( .A0(n9), .A1(n138), .B0(n91), .B1(n126), .C0(n54), .Y(n98)
         );
  INVX2M U98 ( .A(n16), .Y(n128) );
  INVX2M U99 ( .A(n27), .Y(n130) );
  OAI21X2M U100 ( .A0(n60), .A1(n132), .B0(n61), .Y(n59) );
  AOI221XLM U101 ( .A0(n138), .A1(n147), .B0(n14), .B1(n53), .C0(n135), .Y(n60) );
  AOI22X1M U102 ( .A0(N135), .A1(n49), .B0(n62), .B1(n132), .Y(n61) );
  BUFX2M U103 ( .A(ALU_FUN[3]), .Y(n4) );
  INVX2M U104 ( .A(n9), .Y(n126) );
  INVX2M U105 ( .A(n15), .Y(n146) );
  INVX2M U106 ( .A(n14), .Y(n147) );
  INVX2M U107 ( .A(n8), .Y(n152) );
  INVX2M U108 ( .A(n10), .Y(n151) );
  INVX2M U109 ( .A(n11), .Y(n150) );
  INVX2M U110 ( .A(n13), .Y(n148) );
  INVX2M U111 ( .A(n12), .Y(n149) );
  INVX2M U112 ( .A(n7), .Y(n143) );
  BUFX2M U113 ( .A(B[6]), .Y(n6) );
  BUFX2M U114 ( .A(B[7]), .Y(n7) );
  BUFX2M U115 ( .A(B[1]), .Y(n5) );
  BUFX2M U116 ( .A(A[5]), .Y(n13) );
  OAI21X2M U117 ( .A0(n88), .A1(n129), .B0(n89), .Y(n87) );
  AOI221XLM U118 ( .A0(n138), .A1(n151), .B0(n10), .B1(n53), .C0(n135), .Y(n88) );
  AOI22X1M U119 ( .A0(N131), .A1(n49), .B0(n90), .B1(n129), .Y(n89) );
  BUFX2M U120 ( .A(A[4]), .Y(n12) );
  BUFX2M U121 ( .A(A[3]), .Y(n11) );
  OAI21X2M U122 ( .A0(n81), .A1(n131), .B0(n82), .Y(n80) );
  AOI221XLM U123 ( .A0(n138), .A1(n150), .B0(n11), .B1(n53), .C0(n135), .Y(n81) );
  AOI22X1M U124 ( .A0(N132), .A1(n49), .B0(n83), .B1(n131), .Y(n82) );
  BUFX2M U125 ( .A(A[2]), .Y(n10) );
  OAI21X2M U126 ( .A0(n74), .A1(n145), .B0(n75), .Y(n73) );
  AOI221XLM U127 ( .A0(n138), .A1(n149), .B0(n12), .B1(n53), .C0(n135), .Y(n74) );
  AOI22X1M U128 ( .A0(N133), .A1(n49), .B0(n76), .B1(n145), .Y(n75) );
  INVX2M U129 ( .A(B[4]), .Y(n145) );
  BUFX2M U130 ( .A(A[0]), .Y(n8) );
  OAI21X2M U131 ( .A0(n67), .A1(n144), .B0(n68), .Y(n66) );
  AOI221XLM U132 ( .A0(n138), .A1(n148), .B0(n13), .B1(n53), .C0(n135), .Y(n67) );
  AOI22X1M U133 ( .A0(N134), .A1(n49), .B0(n69), .B1(n144), .Y(n68) );
  INVX2M U134 ( .A(B[5]), .Y(n144) );
  OAI2B2X1M U135 ( .A1N(B[0]), .A0(n108), .B0(B[0]), .B1(n109), .Y(n107) );
  AOI221XLM U136 ( .A0(n138), .A1(n152), .B0(n8), .B1(n53), .C0(n135), .Y(n108) );
  AOI221XLM U137 ( .A0(n8), .A1(n138), .B0(n91), .B1(n152), .C0(n54), .Y(n109)
         );
  INVX2M U138 ( .A(B[0]), .Y(n127) );
  INVX2M U139 ( .A(B[2]), .Y(n129) );
  AND3X2M U140 ( .A(n110), .B(ALU_FUN[1]), .C(n116), .Y(n49) );
  AOI21X2M U141 ( .A0(n117), .A1(n118), .B0(ALU_FUN[2]), .Y(n116) );
  NOR4X1M U142 ( .A(n7), .B(n6), .C(B[5]), .D(B[4]), .Y(n118) );
  NOR4X1M U143 ( .A(B[3]), .B(B[2]), .C(n5), .D(B[0]), .Y(n117) );
  INVX2M U144 ( .A(B[3]), .Y(n131) );
  NOR2X1M U145 ( .A(n146), .B(n7), .Y(n122) );
  NAND2BX1M U146 ( .AN(B[4]), .B(n12), .Y(n31) );
  NAND2BX1M U147 ( .AN(n12), .B(B[4]), .Y(n20) );
  CLKNAND2X2M U148 ( .A(n31), .B(n20), .Y(n33) );
  NOR2X1M U149 ( .A(n131), .B(n11), .Y(n28) );
  NOR2X1M U150 ( .A(n129), .B(n10), .Y(n19) );
  NOR2X1M U151 ( .A(n127), .B(n8), .Y(n16) );
  CLKNAND2X2M U152 ( .A(n10), .B(n129), .Y(n30) );
  NAND2BX1M U153 ( .AN(n19), .B(n30), .Y(n25) );
  AOI21X1M U154 ( .A0(n16), .A1(n126), .B0(n5), .Y(n17) );
  AOI211X1M U155 ( .A0(n9), .A1(n128), .B0(n25), .C0(n17), .Y(n18) );
  CLKNAND2X2M U156 ( .A(n11), .B(n131), .Y(n29) );
  OAI31X1M U157 ( .A0(n28), .A1(n19), .A2(n18), .B0(n29), .Y(n21) );
  NAND2BX1M U158 ( .AN(n13), .B(B[5]), .Y(n120) );
  OAI211X1M U159 ( .A0(n33), .A1(n21), .B0(n20), .C0(n120), .Y(n22) );
  NAND2BX1M U160 ( .AN(B[5]), .B(n13), .Y(n32) );
  XNOR2X1M U161 ( .A(n14), .B(n6), .Y(n119) );
  AOI32X1M U162 ( .A0(n22), .A1(n32), .A2(n119), .B0(n6), .B1(n147), .Y(n23)
         );
  CLKNAND2X2M U163 ( .A(n7), .B(n146), .Y(n123) );
  OAI21X1M U164 ( .A0(n122), .A1(n23), .B0(n123), .Y(N179) );
  CLKNAND2X2M U165 ( .A(n8), .B(n127), .Y(n26) );
  OA21X1M U166 ( .A0(n26), .A1(n126), .B0(n5), .Y(n24) );
  AOI211X1M U167 ( .A0(n26), .A1(n126), .B0(n25), .C0(n24), .Y(n27) );
  AOI31X1M U168 ( .A0(n130), .A1(n30), .A2(n29), .B0(n28), .Y(n34) );
  OAI2B11X1M U169 ( .A1N(n34), .A0(n33), .B0(n32), .C0(n31), .Y(n121) );
  AOI32X1M U170 ( .A0(n121), .A1(n120), .A2(n119), .B0(n14), .B1(n132), .Y(
        n124) );
  AOI2B1X1M U171 ( .A1N(n124), .A0(n123), .B0(n122), .Y(n125) );
  CLKINVX1M U172 ( .A(n125), .Y(N178) );
  NOR2X1M U173 ( .A(N179), .B(N178), .Y(N177) );
endmodule


module FIFO_WR ( W_CLK, W_RST, W_INC, wq2_rptr, waddr, wptr_gray, FULL );
  input [3:0] wq2_rptr;
  output [2:0] waddr;
  output [3:0] wptr_gray;
  input W_CLK, W_RST, W_INC;
  output FULL;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;
  wire   [3:0] wptr_gray_comb;

  DFFRQX2M \wptr_reg[3]  ( .D(n11), .CK(W_CLK), .RN(W_RST), .Q(
        wptr_gray_comb[3]) );
  DFFRQX2M \wptr_reg[2]  ( .D(n12), .CK(W_CLK), .RN(W_RST), .Q(waddr[2]) );
  DFFRQX2M \wptr_gray_reg[2]  ( .D(wptr_gray_comb[2]), .CK(W_CLK), .RN(W_RST), 
        .Q(wptr_gray[2]) );
  DFFRQX2M \wptr_gray_reg[1]  ( .D(wptr_gray_comb[1]), .CK(W_CLK), .RN(W_RST), 
        .Q(wptr_gray[1]) );
  DFFRQX2M \wptr_gray_reg[0]  ( .D(wptr_gray_comb[0]), .CK(W_CLK), .RN(W_RST), 
        .Q(wptr_gray[0]) );
  DFFRX1M \wptr_reg[0]  ( .D(n14), .CK(W_CLK), .RN(W_RST), .Q(waddr[0]), .QN(
        n1) );
  DFFRQX2M \wptr_reg[1]  ( .D(n13), .CK(W_CLK), .RN(W_RST), .Q(waddr[1]) );
  DFFRQX2M \wptr_gray_reg[3]  ( .D(wptr_gray_comb[3]), .CK(W_CLK), .RN(W_RST), 
        .Q(wptr_gray[3]) );
  NAND2X2M U3 ( .A(W_INC), .B(n6), .Y(n5) );
  INVX2M U4 ( .A(n6), .Y(FULL) );
  XNOR2X2M U5 ( .A(wptr_gray_comb[1]), .B(wq2_rptr[1]), .Y(n7) );
  XNOR2X2M U6 ( .A(n1), .B(waddr[1]), .Y(wptr_gray_comb[0]) );
  NOR2X2M U7 ( .A(n5), .B(n1), .Y(n4) );
  XNOR2X2M U8 ( .A(wptr_gray_comb[3]), .B(n2), .Y(n11) );
  NAND2BX2M U9 ( .AN(n3), .B(waddr[2]), .Y(n2) );
  NAND4X2M U10 ( .A(n7), .B(n8), .C(n9), .D(n10), .Y(n6) );
  CLKXOR2X2M U11 ( .A(wq2_rptr[3]), .B(wptr_gray_comb[3]), .Y(n10) );
  XNOR2X2M U12 ( .A(wptr_gray_comb[0]), .B(wq2_rptr[0]), .Y(n8) );
  CLKXOR2X2M U13 ( .A(wq2_rptr[2]), .B(wptr_gray_comb[2]), .Y(n9) );
  NAND2X2M U14 ( .A(n4), .B(waddr[1]), .Y(n3) );
  CLKXOR2X2M U15 ( .A(wptr_gray_comb[3]), .B(waddr[2]), .Y(wptr_gray_comb[2])
         );
  CLKXOR2X2M U16 ( .A(waddr[1]), .B(waddr[2]), .Y(wptr_gray_comb[1]) );
  XNOR2X2M U17 ( .A(waddr[2]), .B(n3), .Y(n12) );
  CLKXOR2X2M U18 ( .A(waddr[1]), .B(n4), .Y(n13) );
  CLKXOR2X2M U19 ( .A(n1), .B(n5), .Y(n14) );
endmodule


module FIFO_RD ( R_CLK, R_RST, R_INC, rq2_wptr, raddr, rptr_gray, EMPTY );
  input [3:0] rq2_wptr;
  output [2:0] raddr;
  output [3:0] rptr_gray;
  input R_CLK, R_RST, R_INC;
  output EMPTY;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;
  wire   [3:0] rptr_gray_comb;

  DFFRQX2M \rptr_reg[3]  ( .D(n11), .CK(R_CLK), .RN(R_RST), .Q(
        rptr_gray_comb[3]) );
  DFFRX1M \rptr_reg[0]  ( .D(n14), .CK(R_CLK), .RN(R_RST), .Q(raddr[0]), .QN(
        n1) );
  DFFRQX2M \rptr_reg[2]  ( .D(n12), .CK(R_CLK), .RN(R_RST), .Q(raddr[2]) );
  DFFRQX2M \rptr_gray_reg[3]  ( .D(rptr_gray_comb[3]), .CK(R_CLK), .RN(R_RST), 
        .Q(rptr_gray[3]) );
  DFFRQX2M \rptr_gray_reg[2]  ( .D(rptr_gray_comb[2]), .CK(R_CLK), .RN(R_RST), 
        .Q(rptr_gray[2]) );
  DFFRQX2M \rptr_gray_reg[1]  ( .D(rptr_gray_comb[1]), .CK(R_CLK), .RN(R_RST), 
        .Q(rptr_gray[1]) );
  DFFRQX2M \rptr_gray_reg[0]  ( .D(rptr_gray_comb[0]), .CK(R_CLK), .RN(R_RST), 
        .Q(rptr_gray[0]) );
  DFFRQX2M \rptr_reg[1]  ( .D(n13), .CK(R_CLK), .RN(R_RST), .Q(raddr[1]) );
  INVX2M U3 ( .A(n6), .Y(EMPTY) );
  XNOR2X2M U4 ( .A(rptr_gray_comb[1]), .B(rq2_wptr[1]), .Y(n7) );
  XNOR2X2M U5 ( .A(n1), .B(raddr[1]), .Y(rptr_gray_comb[0]) );
  NAND4X2M U6 ( .A(n7), .B(n8), .C(n9), .D(n10), .Y(n6) );
  XNOR2X2M U7 ( .A(rptr_gray_comb[3]), .B(rq2_wptr[3]), .Y(n9) );
  XNOR2X2M U8 ( .A(rptr_gray_comb[2]), .B(rq2_wptr[2]), .Y(n10) );
  XNOR2X2M U9 ( .A(rptr_gray_comb[0]), .B(rq2_wptr[0]), .Y(n8) );
  CLKXOR2X2M U10 ( .A(raddr[1]), .B(raddr[2]), .Y(rptr_gray_comb[1]) );
  CLKXOR2X2M U11 ( .A(rptr_gray_comb[3]), .B(raddr[2]), .Y(rptr_gray_comb[2])
         );
  NOR2X2M U12 ( .A(n5), .B(n1), .Y(n4) );
  XNOR2X2M U13 ( .A(raddr[2]), .B(n3), .Y(n12) );
  NAND2X2M U14 ( .A(n4), .B(raddr[1]), .Y(n3) );
  NAND2X2M U15 ( .A(R_INC), .B(n6), .Y(n5) );
  XNOR2X2M U16 ( .A(rptr_gray_comb[3]), .B(n2), .Y(n11) );
  NAND2BX2M U17 ( .AN(n3), .B(raddr[2]), .Y(n2) );
  CLKXOR2X2M U18 ( .A(raddr[1]), .B(n4), .Y(n13) );
  CLKXOR2X2M U19 ( .A(n1), .B(n5), .Y(n14) );
endmodule


module DF_SYNC_NUM_STAGES2_BUS_WIDTH4_0 ( CLK, RST, ASYNC, SYNC );
  input [3:0] ASYNC;
  output [3:0] SYNC;
  input CLK, RST;
  wire   \sync_reg[3][0] , \sync_reg[2][0] , \sync_reg[1][0] ,
         \sync_reg[0][0] ;

  DFFRQX2M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[1]) );
  DFFRQX2M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[0]) );
  DFFRQX2M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[3]) );
  DFFRQX2M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[2]) );
  DFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[3][0] ) );
  DFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[2][0] ) );
  DFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[1][0] ) );
  DFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[0][0] ) );
endmodule


module DF_SYNC_NUM_STAGES2_BUS_WIDTH4_1 ( CLK, RST, ASYNC, SYNC );
  input [3:0] ASYNC;
  output [3:0] SYNC;
  input CLK, RST;
  wire   \sync_reg[3][0] , \sync_reg[2][0] , \sync_reg[1][0] ,
         \sync_reg[0][0] ;

  DFFRQX2M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[1]) );
  DFFRQX2M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[3]) );
  DFFRQX2M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[2]) );
  DFFRQX2M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[0]) );
  DFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[3][0] ) );
  DFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[2][0] ) );
  DFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[1][0] ) );
  DFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[0][0] ) );
endmodule


module FIFO_MEM_CNTRL_DATA_WIDTH8 ( W_CLK, W_RST, W_INC, FULL, WR_DATA, waddr, 
        raddr, RD_DATA );
  input [7:0] WR_DATA;
  input [2:0] waddr;
  input [2:0] raddr;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, FULL;
  wire   N10, N11, N12, \MEM[0][7] , \MEM[0][6] , \MEM[0][5] , \MEM[0][4] ,
         \MEM[0][3] , \MEM[0][2] , \MEM[0][1] , \MEM[0][0] , \MEM[1][7] ,
         \MEM[1][6] , \MEM[1][5] , \MEM[1][4] , \MEM[1][3] , \MEM[1][2] ,
         \MEM[1][1] , \MEM[1][0] , \MEM[2][7] , \MEM[2][6] , \MEM[2][5] ,
         \MEM[2][4] , \MEM[2][3] , \MEM[2][2] , \MEM[2][1] , \MEM[2][0] ,
         \MEM[3][7] , \MEM[3][6] , \MEM[3][5] , \MEM[3][4] , \MEM[3][3] ,
         \MEM[3][2] , \MEM[3][1] , \MEM[3][0] , \MEM[4][7] , \MEM[4][6] ,
         \MEM[4][5] , \MEM[4][4] , \MEM[4][3] , \MEM[4][2] , \MEM[4][1] ,
         \MEM[4][0] , \MEM[5][7] , \MEM[5][6] , \MEM[5][5] , \MEM[5][4] ,
         \MEM[5][3] , \MEM[5][2] , \MEM[5][1] , \MEM[5][0] , \MEM[6][7] ,
         \MEM[6][6] , \MEM[6][5] , \MEM[6][4] , \MEM[6][3] , \MEM[6][2] ,
         \MEM[6][1] , \MEM[6][0] , \MEM[7][7] , \MEM[7][6] , \MEM[7][5] ,
         \MEM[7][4] , \MEM[7][3] , \MEM[7][2] , \MEM[7][1] , \MEM[7][0] , n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115;
  assign N10 = raddr[0];
  assign N11 = raddr[1];
  assign N12 = raddr[2];

  DFFRQX2M \MEM_reg[1][7]  ( .D(n77), .CK(W_CLK), .RN(n101), .Q(\MEM[1][7] )
         );
  DFFRQX2M \MEM_reg[1][6]  ( .D(n76), .CK(W_CLK), .RN(n101), .Q(\MEM[1][6] )
         );
  DFFRQX2M \MEM_reg[1][5]  ( .D(n75), .CK(W_CLK), .RN(n101), .Q(\MEM[1][5] )
         );
  DFFRQX2M \MEM_reg[1][4]  ( .D(n74), .CK(W_CLK), .RN(n101), .Q(\MEM[1][4] )
         );
  DFFRQX2M \MEM_reg[1][3]  ( .D(n73), .CK(W_CLK), .RN(n101), .Q(\MEM[1][3] )
         );
  DFFRQX2M \MEM_reg[1][2]  ( .D(n72), .CK(W_CLK), .RN(n102), .Q(\MEM[1][2] )
         );
  DFFRQX2M \MEM_reg[1][1]  ( .D(n71), .CK(W_CLK), .RN(n102), .Q(\MEM[1][1] )
         );
  DFFRQX2M \MEM_reg[1][0]  ( .D(n70), .CK(W_CLK), .RN(n102), .Q(\MEM[1][0] )
         );
  DFFRQX2M \MEM_reg[5][7]  ( .D(n45), .CK(W_CLK), .RN(n104), .Q(\MEM[5][7] )
         );
  DFFRQX2M \MEM_reg[5][6]  ( .D(n44), .CK(W_CLK), .RN(n104), .Q(\MEM[5][6] )
         );
  DFFRQX2M \MEM_reg[5][5]  ( .D(n43), .CK(W_CLK), .RN(n104), .Q(\MEM[5][5] )
         );
  DFFRQX2M \MEM_reg[5][4]  ( .D(n42), .CK(W_CLK), .RN(n104), .Q(\MEM[5][4] )
         );
  DFFRQX2M \MEM_reg[5][3]  ( .D(n41), .CK(W_CLK), .RN(n104), .Q(\MEM[5][3] )
         );
  DFFRQX2M \MEM_reg[5][2]  ( .D(n40), .CK(W_CLK), .RN(n104), .Q(\MEM[5][2] )
         );
  DFFRQX2M \MEM_reg[5][1]  ( .D(n39), .CK(W_CLK), .RN(n104), .Q(\MEM[5][1] )
         );
  DFFRQX2M \MEM_reg[5][0]  ( .D(n38), .CK(W_CLK), .RN(n104), .Q(\MEM[5][0] )
         );
  DFFRQX2M \MEM_reg[3][7]  ( .D(n61), .CK(W_CLK), .RN(n102), .Q(\MEM[3][7] )
         );
  DFFRQX2M \MEM_reg[3][6]  ( .D(n60), .CK(W_CLK), .RN(n102), .Q(\MEM[3][6] )
         );
  DFFRQX2M \MEM_reg[3][5]  ( .D(n59), .CK(W_CLK), .RN(n103), .Q(\MEM[3][5] )
         );
  DFFRQX2M \MEM_reg[3][4]  ( .D(n58), .CK(W_CLK), .RN(n103), .Q(\MEM[3][4] )
         );
  DFFRQX2M \MEM_reg[3][3]  ( .D(n57), .CK(W_CLK), .RN(n103), .Q(\MEM[3][3] )
         );
  DFFRQX2M \MEM_reg[3][2]  ( .D(n56), .CK(W_CLK), .RN(n103), .Q(\MEM[3][2] )
         );
  DFFRQX2M \MEM_reg[3][1]  ( .D(n55), .CK(W_CLK), .RN(n103), .Q(\MEM[3][1] )
         );
  DFFRQX2M \MEM_reg[3][0]  ( .D(n54), .CK(W_CLK), .RN(n103), .Q(\MEM[3][0] )
         );
  DFFRQX2M \MEM_reg[7][7]  ( .D(n29), .CK(W_CLK), .RN(n105), .Q(\MEM[7][7] )
         );
  DFFRQX2M \MEM_reg[7][6]  ( .D(n28), .CK(W_CLK), .RN(n105), .Q(\MEM[7][6] )
         );
  DFFRQX2M \MEM_reg[7][5]  ( .D(n27), .CK(W_CLK), .RN(n105), .Q(\MEM[7][5] )
         );
  DFFRQX2M \MEM_reg[7][4]  ( .D(n26), .CK(W_CLK), .RN(n105), .Q(\MEM[7][4] )
         );
  DFFRQX2M \MEM_reg[7][3]  ( .D(n25), .CK(W_CLK), .RN(n105), .Q(\MEM[7][3] )
         );
  DFFRQX2M \MEM_reg[7][2]  ( .D(n24), .CK(W_CLK), .RN(n105), .Q(\MEM[7][2] )
         );
  DFFRQX2M \MEM_reg[7][1]  ( .D(n23), .CK(W_CLK), .RN(n105), .Q(\MEM[7][1] )
         );
  DFFRQX2M \MEM_reg[7][0]  ( .D(n22), .CK(W_CLK), .RN(n105), .Q(\MEM[7][0] )
         );
  DFFRQX2M \MEM_reg[2][7]  ( .D(n69), .CK(W_CLK), .RN(n102), .Q(\MEM[2][7] )
         );
  DFFRQX2M \MEM_reg[2][6]  ( .D(n68), .CK(W_CLK), .RN(n102), .Q(\MEM[2][6] )
         );
  DFFRQX2M \MEM_reg[2][5]  ( .D(n67), .CK(W_CLK), .RN(n102), .Q(\MEM[2][5] )
         );
  DFFRQX2M \MEM_reg[2][4]  ( .D(n66), .CK(W_CLK), .RN(n102), .Q(\MEM[2][4] )
         );
  DFFRQX2M \MEM_reg[2][3]  ( .D(n65), .CK(W_CLK), .RN(n102), .Q(\MEM[2][3] )
         );
  DFFRQX2M \MEM_reg[2][2]  ( .D(n64), .CK(W_CLK), .RN(n102), .Q(\MEM[2][2] )
         );
  DFFRQX2M \MEM_reg[2][1]  ( .D(n63), .CK(W_CLK), .RN(n102), .Q(\MEM[2][1] )
         );
  DFFRQX2M \MEM_reg[2][0]  ( .D(n62), .CK(W_CLK), .RN(n102), .Q(\MEM[2][0] )
         );
  DFFRQX2M \MEM_reg[6][7]  ( .D(n37), .CK(W_CLK), .RN(n104), .Q(\MEM[6][7] )
         );
  DFFRQX2M \MEM_reg[6][6]  ( .D(n36), .CK(W_CLK), .RN(n104), .Q(\MEM[6][6] )
         );
  DFFRQX2M \MEM_reg[6][5]  ( .D(n35), .CK(W_CLK), .RN(n104), .Q(\MEM[6][5] )
         );
  DFFRQX2M \MEM_reg[6][4]  ( .D(n34), .CK(W_CLK), .RN(n104), .Q(\MEM[6][4] )
         );
  DFFRQX2M \MEM_reg[6][3]  ( .D(n33), .CK(W_CLK), .RN(n105), .Q(\MEM[6][3] )
         );
  DFFRQX2M \MEM_reg[6][2]  ( .D(n32), .CK(W_CLK), .RN(n105), .Q(\MEM[6][2] )
         );
  DFFRQX2M \MEM_reg[6][1]  ( .D(n31), .CK(W_CLK), .RN(n105), .Q(\MEM[6][1] )
         );
  DFFRQX2M \MEM_reg[6][0]  ( .D(n30), .CK(W_CLK), .RN(n105), .Q(\MEM[6][0] )
         );
  DFFRQX2M \MEM_reg[0][7]  ( .D(n85), .CK(W_CLK), .RN(n101), .Q(\MEM[0][7] )
         );
  DFFRQX2M \MEM_reg[0][6]  ( .D(n84), .CK(W_CLK), .RN(n101), .Q(\MEM[0][6] )
         );
  DFFRQX2M \MEM_reg[0][5]  ( .D(n83), .CK(W_CLK), .RN(n101), .Q(\MEM[0][5] )
         );
  DFFRQX2M \MEM_reg[0][4]  ( .D(n82), .CK(W_CLK), .RN(n101), .Q(\MEM[0][4] )
         );
  DFFRQX2M \MEM_reg[0][3]  ( .D(n81), .CK(W_CLK), .RN(n101), .Q(\MEM[0][3] )
         );
  DFFRQX2M \MEM_reg[0][2]  ( .D(n80), .CK(W_CLK), .RN(n101), .Q(\MEM[0][2] )
         );
  DFFRQX2M \MEM_reg[0][1]  ( .D(n79), .CK(W_CLK), .RN(n101), .Q(\MEM[0][1] )
         );
  DFFRQX2M \MEM_reg[0][0]  ( .D(n78), .CK(W_CLK), .RN(n101), .Q(\MEM[0][0] )
         );
  DFFRQX2M \MEM_reg[4][7]  ( .D(n53), .CK(W_CLK), .RN(n103), .Q(\MEM[4][7] )
         );
  DFFRQX2M \MEM_reg[4][6]  ( .D(n52), .CK(W_CLK), .RN(n103), .Q(\MEM[4][6] )
         );
  DFFRQX2M \MEM_reg[4][5]  ( .D(n51), .CK(W_CLK), .RN(n103), .Q(\MEM[4][5] )
         );
  DFFRQX2M \MEM_reg[4][4]  ( .D(n50), .CK(W_CLK), .RN(n103), .Q(\MEM[4][4] )
         );
  DFFRQX2M \MEM_reg[4][3]  ( .D(n49), .CK(W_CLK), .RN(n103), .Q(\MEM[4][3] )
         );
  DFFRQX2M \MEM_reg[4][2]  ( .D(n48), .CK(W_CLK), .RN(n103), .Q(\MEM[4][2] )
         );
  DFFRQX2M \MEM_reg[4][1]  ( .D(n47), .CK(W_CLK), .RN(n103), .Q(\MEM[4][1] )
         );
  DFFRQX2M \MEM_reg[4][0]  ( .D(n46), .CK(W_CLK), .RN(n104), .Q(\MEM[4][0] )
         );
  BUFX2M U2 ( .A(n11), .Y(n98) );
  BUFX2M U3 ( .A(n19), .Y(n94) );
  BUFX2M U4 ( .A(n17), .Y(n95) );
  BUFX2M U5 ( .A(n13), .Y(n97) );
  BUFX2M U6 ( .A(n14), .Y(n96) );
  BUFX2M U7 ( .A(n99), .Y(n103) );
  BUFX2M U8 ( .A(n99), .Y(n102) );
  BUFX2M U9 ( .A(n99), .Y(n101) );
  BUFX2M U10 ( .A(n100), .Y(n104) );
  BUFX2M U11 ( .A(n100), .Y(n105) );
  NOR2BX2M U12 ( .AN(W_INC), .B(FULL), .Y(n16) );
  BUFX2M U13 ( .A(W_RST), .Y(n99) );
  BUFX2M U14 ( .A(W_RST), .Y(n100) );
  NAND3X2M U15 ( .A(n106), .B(n107), .C(n12), .Y(n15) );
  NAND3X2M U16 ( .A(n106), .B(n107), .C(n18), .Y(n21) );
  NOR2BX2M U17 ( .AN(n16), .B(waddr[2]), .Y(n18) );
  OAI2BB2X1M U18 ( .B0(n115), .B1(n21), .A0N(\MEM[0][0] ), .A1N(n21), .Y(n78)
         );
  OAI2BB2X1M U19 ( .B0(n114), .B1(n21), .A0N(\MEM[0][1] ), .A1N(n21), .Y(n79)
         );
  OAI2BB2X1M U20 ( .B0(n113), .B1(n21), .A0N(\MEM[0][2] ), .A1N(n21), .Y(n80)
         );
  OAI2BB2X1M U21 ( .B0(n112), .B1(n21), .A0N(\MEM[0][3] ), .A1N(n21), .Y(n81)
         );
  OAI2BB2X1M U22 ( .B0(n111), .B1(n21), .A0N(\MEM[0][4] ), .A1N(n21), .Y(n82)
         );
  OAI2BB2X1M U23 ( .B0(n110), .B1(n21), .A0N(\MEM[0][5] ), .A1N(n21), .Y(n83)
         );
  OAI2BB2X1M U24 ( .B0(n109), .B1(n21), .A0N(\MEM[0][6] ), .A1N(n21), .Y(n84)
         );
  OAI2BB2X1M U25 ( .B0(n108), .B1(n21), .A0N(\MEM[0][7] ), .A1N(n21), .Y(n85)
         );
  OAI2BB2X1M U26 ( .B0(n115), .B1(n15), .A0N(\MEM[4][0] ), .A1N(n15), .Y(n46)
         );
  OAI2BB2X1M U27 ( .B0(n114), .B1(n15), .A0N(\MEM[4][1] ), .A1N(n15), .Y(n47)
         );
  OAI2BB2X1M U28 ( .B0(n113), .B1(n15), .A0N(\MEM[4][2] ), .A1N(n15), .Y(n48)
         );
  OAI2BB2X1M U29 ( .B0(n112), .B1(n15), .A0N(\MEM[4][3] ), .A1N(n15), .Y(n49)
         );
  OAI2BB2X1M U30 ( .B0(n111), .B1(n15), .A0N(\MEM[4][4] ), .A1N(n15), .Y(n50)
         );
  OAI2BB2X1M U31 ( .B0(n110), .B1(n15), .A0N(\MEM[4][5] ), .A1N(n15), .Y(n51)
         );
  OAI2BB2X1M U32 ( .B0(n109), .B1(n15), .A0N(\MEM[4][6] ), .A1N(n15), .Y(n52)
         );
  OAI2BB2X1M U33 ( .B0(n108), .B1(n15), .A0N(\MEM[4][7] ), .A1N(n15), .Y(n53)
         );
  BUFX2M U34 ( .A(n20), .Y(n93) );
  NAND3X2M U35 ( .A(waddr[0]), .B(n107), .C(n18), .Y(n20) );
  OAI2BB2X1M U36 ( .B0(n115), .B1(n97), .A0N(\MEM[6][0] ), .A1N(n97), .Y(n30)
         );
  OAI2BB2X1M U37 ( .B0(n114), .B1(n97), .A0N(\MEM[6][1] ), .A1N(n97), .Y(n31)
         );
  OAI2BB2X1M U38 ( .B0(n113), .B1(n97), .A0N(\MEM[6][2] ), .A1N(n97), .Y(n32)
         );
  OAI2BB2X1M U39 ( .B0(n112), .B1(n97), .A0N(\MEM[6][3] ), .A1N(n97), .Y(n33)
         );
  OAI2BB2X1M U40 ( .B0(n111), .B1(n97), .A0N(\MEM[6][4] ), .A1N(n97), .Y(n34)
         );
  OAI2BB2X1M U41 ( .B0(n110), .B1(n97), .A0N(\MEM[6][5] ), .A1N(n97), .Y(n35)
         );
  OAI2BB2X1M U42 ( .B0(n109), .B1(n97), .A0N(\MEM[6][6] ), .A1N(n97), .Y(n36)
         );
  OAI2BB2X1M U43 ( .B0(n108), .B1(n97), .A0N(\MEM[6][7] ), .A1N(n97), .Y(n37)
         );
  OAI2BB2X1M U44 ( .B0(n115), .B1(n96), .A0N(\MEM[5][0] ), .A1N(n96), .Y(n38)
         );
  OAI2BB2X1M U45 ( .B0(n114), .B1(n96), .A0N(\MEM[5][1] ), .A1N(n96), .Y(n39)
         );
  OAI2BB2X1M U46 ( .B0(n113), .B1(n96), .A0N(\MEM[5][2] ), .A1N(n96), .Y(n40)
         );
  OAI2BB2X1M U47 ( .B0(n112), .B1(n96), .A0N(\MEM[5][3] ), .A1N(n96), .Y(n41)
         );
  OAI2BB2X1M U48 ( .B0(n111), .B1(n96), .A0N(\MEM[5][4] ), .A1N(n96), .Y(n42)
         );
  OAI2BB2X1M U49 ( .B0(n110), .B1(n96), .A0N(\MEM[5][5] ), .A1N(n96), .Y(n43)
         );
  OAI2BB2X1M U50 ( .B0(n109), .B1(n96), .A0N(\MEM[5][6] ), .A1N(n96), .Y(n44)
         );
  OAI2BB2X1M U51 ( .B0(n108), .B1(n96), .A0N(\MEM[5][7] ), .A1N(n96), .Y(n45)
         );
  OAI2BB2X1M U52 ( .B0(n115), .B1(n95), .A0N(\MEM[3][0] ), .A1N(n95), .Y(n54)
         );
  OAI2BB2X1M U53 ( .B0(n114), .B1(n95), .A0N(\MEM[3][1] ), .A1N(n95), .Y(n55)
         );
  OAI2BB2X1M U54 ( .B0(n113), .B1(n95), .A0N(\MEM[3][2] ), .A1N(n95), .Y(n56)
         );
  OAI2BB2X1M U55 ( .B0(n112), .B1(n95), .A0N(\MEM[3][3] ), .A1N(n95), .Y(n57)
         );
  OAI2BB2X1M U56 ( .B0(n111), .B1(n95), .A0N(\MEM[3][4] ), .A1N(n95), .Y(n58)
         );
  OAI2BB2X1M U57 ( .B0(n110), .B1(n95), .A0N(\MEM[3][5] ), .A1N(n95), .Y(n59)
         );
  OAI2BB2X1M U58 ( .B0(n109), .B1(n95), .A0N(\MEM[3][6] ), .A1N(n95), .Y(n60)
         );
  OAI2BB2X1M U59 ( .B0(n108), .B1(n95), .A0N(\MEM[3][7] ), .A1N(n95), .Y(n61)
         );
  OAI2BB2X1M U60 ( .B0(n115), .B1(n94), .A0N(\MEM[2][0] ), .A1N(n94), .Y(n62)
         );
  OAI2BB2X1M U61 ( .B0(n114), .B1(n94), .A0N(\MEM[2][1] ), .A1N(n94), .Y(n63)
         );
  OAI2BB2X1M U62 ( .B0(n113), .B1(n94), .A0N(\MEM[2][2] ), .A1N(n94), .Y(n64)
         );
  OAI2BB2X1M U63 ( .B0(n112), .B1(n94), .A0N(\MEM[2][3] ), .A1N(n94), .Y(n65)
         );
  OAI2BB2X1M U64 ( .B0(n111), .B1(n94), .A0N(\MEM[2][4] ), .A1N(n94), .Y(n66)
         );
  OAI2BB2X1M U65 ( .B0(n110), .B1(n94), .A0N(\MEM[2][5] ), .A1N(n94), .Y(n67)
         );
  OAI2BB2X1M U66 ( .B0(n109), .B1(n94), .A0N(\MEM[2][6] ), .A1N(n94), .Y(n68)
         );
  OAI2BB2X1M U67 ( .B0(n108), .B1(n94), .A0N(\MEM[2][7] ), .A1N(n94), .Y(n69)
         );
  OAI2BB2X1M U68 ( .B0(n115), .B1(n93), .A0N(\MEM[1][0] ), .A1N(n93), .Y(n70)
         );
  OAI2BB2X1M U69 ( .B0(n114), .B1(n93), .A0N(\MEM[1][1] ), .A1N(n93), .Y(n71)
         );
  OAI2BB2X1M U70 ( .B0(n113), .B1(n93), .A0N(\MEM[1][2] ), .A1N(n93), .Y(n72)
         );
  OAI2BB2X1M U71 ( .B0(n112), .B1(n93), .A0N(\MEM[1][3] ), .A1N(n93), .Y(n73)
         );
  OAI2BB2X1M U72 ( .B0(n111), .B1(n93), .A0N(\MEM[1][4] ), .A1N(n93), .Y(n74)
         );
  OAI2BB2X1M U73 ( .B0(n110), .B1(n93), .A0N(\MEM[1][5] ), .A1N(n93), .Y(n75)
         );
  OAI2BB2X1M U74 ( .B0(n109), .B1(n93), .A0N(\MEM[1][6] ), .A1N(n93), .Y(n76)
         );
  OAI2BB2X1M U75 ( .B0(n108), .B1(n93), .A0N(\MEM[1][7] ), .A1N(n93), .Y(n77)
         );
  OAI2BB2X1M U76 ( .B0(n98), .B1(n115), .A0N(\MEM[7][0] ), .A1N(n98), .Y(n22)
         );
  OAI2BB2X1M U77 ( .B0(n98), .B1(n114), .A0N(\MEM[7][1] ), .A1N(n98), .Y(n23)
         );
  OAI2BB2X1M U78 ( .B0(n98), .B1(n113), .A0N(\MEM[7][2] ), .A1N(n98), .Y(n24)
         );
  OAI2BB2X1M U79 ( .B0(n98), .B1(n112), .A0N(\MEM[7][3] ), .A1N(n98), .Y(n25)
         );
  OAI2BB2X1M U80 ( .B0(n98), .B1(n111), .A0N(\MEM[7][4] ), .A1N(n98), .Y(n26)
         );
  OAI2BB2X1M U81 ( .B0(n98), .B1(n110), .A0N(\MEM[7][5] ), .A1N(n98), .Y(n27)
         );
  OAI2BB2X1M U82 ( .B0(n98), .B1(n109), .A0N(\MEM[7][6] ), .A1N(n98), .Y(n28)
         );
  OAI2BB2X1M U83 ( .B0(n98), .B1(n108), .A0N(\MEM[7][7] ), .A1N(n98), .Y(n29)
         );
  AND2X2M U84 ( .A(waddr[2]), .B(n16), .Y(n12) );
  NAND3X2M U85 ( .A(n12), .B(n107), .C(waddr[0]), .Y(n14) );
  NAND3X2M U86 ( .A(n12), .B(n106), .C(waddr[1]), .Y(n13) );
  NAND3X2M U87 ( .A(waddr[1]), .B(waddr[0]), .C(n18), .Y(n17) );
  NAND3X2M U88 ( .A(waddr[1]), .B(n106), .C(n18), .Y(n19) );
  NAND3X2M U89 ( .A(waddr[0]), .B(n12), .C(waddr[1]), .Y(n11) );
  INVX2M U90 ( .A(waddr[0]), .Y(n106) );
  INVX2M U91 ( .A(waddr[1]), .Y(n107) );
  INVX2M U92 ( .A(WR_DATA[0]), .Y(n115) );
  INVX2M U93 ( .A(WR_DATA[1]), .Y(n114) );
  INVX2M U94 ( .A(WR_DATA[2]), .Y(n113) );
  INVX2M U95 ( .A(WR_DATA[3]), .Y(n112) );
  INVX2M U96 ( .A(WR_DATA[4]), .Y(n111) );
  INVX2M U97 ( .A(WR_DATA[5]), .Y(n110) );
  INVX2M U98 ( .A(WR_DATA[6]), .Y(n109) );
  INVX2M U99 ( .A(WR_DATA[7]), .Y(n108) );
  BUFX4M U100 ( .A(N10), .Y(n92) );
  MX2X2M U101 ( .A(n4), .B(n3), .S0(N12), .Y(RD_DATA[1]) );
  MX4X1M U102 ( .A(\MEM[4][1] ), .B(\MEM[5][1] ), .C(\MEM[6][1] ), .D(
        \MEM[7][1] ), .S0(n92), .S1(N11), .Y(n3) );
  MX4X1M U103 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(n92), .S1(N11), .Y(n4) );
  MX2X2M U104 ( .A(n6), .B(n5), .S0(N12), .Y(RD_DATA[2]) );
  MX4X1M U105 ( .A(\MEM[4][2] ), .B(\MEM[5][2] ), .C(\MEM[6][2] ), .D(
        \MEM[7][2] ), .S0(n92), .S1(N11), .Y(n5) );
  MX4X1M U106 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(n92), .S1(N11), .Y(n6) );
  MX2X2M U107 ( .A(n8), .B(n7), .S0(N12), .Y(RD_DATA[3]) );
  MX4X1M U108 ( .A(\MEM[4][3] ), .B(\MEM[5][3] ), .C(\MEM[6][3] ), .D(
        \MEM[7][3] ), .S0(n92), .S1(N11), .Y(n7) );
  MX4X1M U109 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(n92), .S1(N11), .Y(n8) );
  MX2X2M U110 ( .A(n10), .B(n9), .S0(N12), .Y(RD_DATA[4]) );
  MX4X1M U111 ( .A(\MEM[4][4] ), .B(\MEM[5][4] ), .C(\MEM[6][4] ), .D(
        \MEM[7][4] ), .S0(n92), .S1(N11), .Y(n9) );
  MX4X1M U112 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(n92), .S1(N11), .Y(n10) );
  MX2X2M U113 ( .A(n87), .B(n86), .S0(N12), .Y(RD_DATA[5]) );
  MX4X1M U114 ( .A(\MEM[4][5] ), .B(\MEM[5][5] ), .C(\MEM[6][5] ), .D(
        \MEM[7][5] ), .S0(n92), .S1(N11), .Y(n86) );
  MX4X1M U115 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(n92), .S1(N11), .Y(n87) );
  MX2X2M U116 ( .A(n89), .B(n88), .S0(N12), .Y(RD_DATA[6]) );
  MX4X1M U117 ( .A(\MEM[4][6] ), .B(\MEM[5][6] ), .C(\MEM[6][6] ), .D(
        \MEM[7][6] ), .S0(n92), .S1(N11), .Y(n88) );
  MX4X1M U118 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(n92), .S1(N11), .Y(n89) );
  MX2X2M U119 ( .A(n91), .B(n90), .S0(N12), .Y(RD_DATA[7]) );
  MX4X1M U120 ( .A(\MEM[4][7] ), .B(\MEM[5][7] ), .C(\MEM[6][7] ), .D(
        \MEM[7][7] ), .S0(n92), .S1(N11), .Y(n90) );
  MX4X1M U121 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(n92), .S1(N11), .Y(n91) );
  MX2X2M U122 ( .A(n2), .B(n1), .S0(N12), .Y(RD_DATA[0]) );
  MX4X1M U123 ( .A(\MEM[4][0] ), .B(\MEM[5][0] ), .C(\MEM[6][0] ), .D(
        \MEM[7][0] ), .S0(n92), .S1(N11), .Y(n1) );
  MX4X1M U124 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(n92), .S1(N11), .Y(n2) );
endmodule


module ASYNC_FIFO_DATA_WIDTH8 ( W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        WR_DATA, RD_DATA, FULL, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output FULL, EMPTY;
  wire   n1, n2;
  wire   [3:0] wq2_rptr;
  wire   [2:0] waddr;
  wire   [3:0] wptr_gray;
  wire   [3:0] rq2_wptr;
  wire   [2:0] raddr;
  wire   [3:0] rptr_gray;

  FIFO_WR U0 ( .W_CLK(W_CLK), .W_RST(n1), .W_INC(W_INC), .wq2_rptr(wq2_rptr), 
        .waddr(waddr), .wptr_gray(wptr_gray), .FULL(FULL) );
  FIFO_RD U1 ( .R_CLK(R_CLK), .R_RST(R_RST), .R_INC(R_INC), .rq2_wptr(rq2_wptr), .raddr(raddr), .rptr_gray(rptr_gray), .EMPTY(EMPTY) );
  DF_SYNC_NUM_STAGES2_BUS_WIDTH4_0 U2 ( .CLK(W_CLK), .RST(n1), .ASYNC(
        rptr_gray), .SYNC(wq2_rptr) );
  DF_SYNC_NUM_STAGES2_BUS_WIDTH4_1 U3 ( .CLK(R_CLK), .RST(R_RST), .ASYNC(
        wptr_gray), .SYNC(rq2_wptr) );
  FIFO_MEM_CNTRL_DATA_WIDTH8 U4 ( .W_CLK(W_CLK), .W_RST(n1), .W_INC(W_INC), 
        .FULL(FULL), .WR_DATA(WR_DATA), .waddr(waddr), .raddr(raddr), 
        .RD_DATA(RD_DATA) );
  INVX2M U5 ( .A(n2), .Y(n1) );
  INVX2M U6 ( .A(W_RST), .Y(n2) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M U0_TLATNCAX12M ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module MUX_Prescale ( Prescale, i_div_ratio );
  input [5:0] Prescale;
  output [2:0] i_div_ratio;
  wire   n1, n2, n3;

  OAI21X2M U3 ( .A0(n1), .A1(n3), .B0(n2), .Y(i_div_ratio[0]) );
  AND2X2M U4 ( .A(n2), .B(n3), .Y(i_div_ratio[1]) );
  AND2X2M U5 ( .A(n1), .B(n2), .Y(i_div_ratio[2]) );
  NOR3BX2M U6 ( .AN(Prescale[4]), .B(Prescale[3]), .C(Prescale[5]), .Y(n3) );
  NOR3BX2M U7 ( .AN(Prescale[3]), .B(Prescale[4]), .C(Prescale[5]), .Y(n1) );
  NOR3X2M U8 ( .A(Prescale[2]), .B(Prescale[1]), .C(Prescale[0]), .Y(n2) );
endmodule


module ClkDiv_RATIO_DIV3 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [2:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk_reg, flag, N23, N24, N25, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n1, n2, n3, n4;
  wire   [2:0] counter;

  DFFRQX2M div_clk_reg_reg ( .D(n24), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        div_clk_reg) );
  DFFRQX2M \counter_reg[2]  ( .D(N25), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(N24), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  DFFRQX2M flag_reg ( .D(n25), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \counter_reg[0]  ( .D(N23), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  NAND2BX2M U3 ( .AN(n11), .B(n15), .Y(n10) );
  NAND4BX1M U4 ( .AN(n16), .B(n17), .C(n18), .D(n4), .Y(n15) );
  CLKXOR2X2M U5 ( .A(n3), .B(n21), .Y(n20) );
  NOR2X2M U6 ( .A(n22), .B(n23), .Y(n21) );
  NOR2BX2M U7 ( .AN(N0), .B(i_div_ratio[1]), .Y(n23) );
  AND3X2M U8 ( .A(i_div_ratio[1]), .B(N0), .C(i_div_ratio[2]), .Y(n22) );
  NAND2X2M U9 ( .A(i_div_ratio[0]), .B(N0), .Y(n18) );
  MX2X2M U10 ( .A(i_ref_clk), .B(div_clk_reg), .S0(N0), .Y(o_div_clk) );
  NOR3BX2M U11 ( .AN(n19), .B(counter[2]), .C(n18), .Y(n11) );
  OAI33X2M U12 ( .A0(n1), .A1(flag), .A2(n16), .B0(n20), .B1(n17), .B2(n2), 
        .Y(n19) );
  INVX2M U13 ( .A(flag), .Y(n2) );
  INVX2M U14 ( .A(n17), .Y(n1) );
  XNOR2X2M U15 ( .A(counter[0]), .B(n23), .Y(n17) );
  NOR2X2M U16 ( .A(n10), .B(counter[0]), .Y(N23) );
  OAI21X2M U17 ( .A0(n12), .A1(n4), .B0(n13), .Y(N25) );
  NOR2X2M U18 ( .A(N23), .B(n3), .Y(n12) );
  NAND4BX1M U19 ( .AN(n10), .B(counter[1]), .C(counter[0]), .D(n4), .Y(n13) );
  INVX2M U20 ( .A(counter[1]), .Y(n3) );
  NOR2X2M U21 ( .A(n14), .B(n10), .Y(N24) );
  CLKXOR2X2M U22 ( .A(counter[0]), .B(n3), .Y(n14) );
  CLKXOR2X2M U23 ( .A(n22), .B(counter[1]), .Y(n16) );
  INVX2M U24 ( .A(counter[2]), .Y(n4) );
  CLKXOR2X2M U25 ( .A(flag), .B(n11), .Y(n25) );
  CLKXOR2X2M U26 ( .A(n10), .B(div_clk_reg), .Y(n24) );
  OA21X2M U27 ( .A0(i_div_ratio[2]), .A1(i_div_ratio[1]), .B0(i_clk_en), .Y(N0) );
endmodule


module ClkDiv_RATIO_DIV8_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_RATIO_DIV8_DW01_inc_1 ( A, SUM );
  input [6:0] A;
  output [6:0] SUM;

  wire   [6:2] carry;

  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  CLKXOR2X2M U1 ( .A(carry[6]), .B(A[6]), .Y(SUM[6]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_RATIO_DIV8 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15, N16, N17, N18,
         div_clk_reg, flag, N29, N30, N31, N32, N33, N34, N35, N36, N38, N39,
         N40, N41, N42, N43, N44, N45, n12, n13, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23,
         n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34;
  wire   [6:0] half;
  wire   [7:0] counter;

  ClkDiv_RATIO_DIV8_DW01_inc_0 add_39 ( .A(counter), .SUM({N36, N35, N34, N33, 
        N32, N31, N30, N29}) );
  ClkDiv_RATIO_DIV8_DW01_inc_1 add_13 ( .A(half), .SUM({N18, N17, N16, N15, 
        N14, N13, N12}) );
  DFFRQX2M div_clk_reg_reg ( .D(n12), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        div_clk_reg) );
  DFFRQX2M flag_reg ( .D(n13), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \counter_reg[7]  ( .D(N45), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(N38), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[6]  ( .D(N44), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[5]  ( .D(N43), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[4]  ( .D(N42), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[3]  ( .D(N41), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  DFFRQX2M \counter_reg[2]  ( .D(N40), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(N39), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  OAI31X1M U3 ( .A0(n9), .A1(n10), .A2(n11), .B0(n7), .Y(n8) );
  MX2X2M U4 ( .A(i_ref_clk), .B(div_clk_reg), .S0(N0), .Y(o_div_clk) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  AOI21BX2M U6 ( .A0(n33), .A1(n34), .B0N(i_clk_en), .Y(N0) );
  INVX2M U7 ( .A(i_div_ratio[5]), .Y(n6) );
  CLKINVX1M U8 ( .A(i_div_ratio[1]), .Y(N5) );
  OAI2BB1X1M U9 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(N6)
         );
  OR2X1M U10 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U11 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(N7) );
  NOR2X1M U12 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  AO21XLM U13 ( .A0(n2), .A1(i_div_ratio[4]), .B0(n3), .Y(N8) );
  CLKNAND2X2M U14 ( .A(n3), .B(n6), .Y(n4) );
  OAI21X1M U15 ( .A0(n3), .A1(n6), .B0(n4), .Y(N9) );
  XNOR2X1M U16 ( .A(i_div_ratio[6]), .B(n4), .Y(N10) );
  NOR2X1M U17 ( .A(i_div_ratio[6]), .B(n4), .Y(n5) );
  CLKXOR2X2M U18 ( .A(i_div_ratio[7]), .B(n5), .Y(N11) );
  XNOR2X1M U19 ( .A(flag), .B(n7), .Y(n13) );
  CLKXOR2X2M U20 ( .A(n8), .B(div_clk_reg), .Y(n12) );
  NOR2BX1M U21 ( .AN(N36), .B(n8), .Y(N45) );
  NOR2BX1M U22 ( .AN(N35), .B(n8), .Y(N44) );
  NOR2BX1M U23 ( .AN(N34), .B(n8), .Y(N43) );
  NOR2BX1M U24 ( .AN(N33), .B(n8), .Y(N42) );
  NOR2BX1M U25 ( .AN(N32), .B(n8), .Y(N41) );
  NOR2BX1M U26 ( .AN(N31), .B(n8), .Y(N40) );
  NOR2BX1M U27 ( .AN(N30), .B(n8), .Y(N39) );
  NOR2BX1M U28 ( .AN(N29), .B(n8), .Y(N38) );
  CLKNAND2X2M U29 ( .A(n14), .B(n10), .Y(n7) );
  MXI2X1M U30 ( .A(n15), .B(n16), .S0(flag), .Y(n14) );
  CLKNAND2X2M U31 ( .A(n17), .B(n18), .Y(n16) );
  NOR4X1M U32 ( .A(counter[7]), .B(n19), .C(n20), .D(n21), .Y(n18) );
  CLKXOR2X2M U33 ( .A(counter[5]), .B(N17), .Y(n21) );
  CLKXOR2X2M U34 ( .A(counter[4]), .B(N16), .Y(n20) );
  CLKXOR2X2M U35 ( .A(counter[3]), .B(N15), .Y(n19) );
  NOR4X1M U36 ( .A(n22), .B(n23), .C(n24), .D(n25), .Y(n17) );
  CLKXOR2X2M U37 ( .A(counter[2]), .B(N14), .Y(n25) );
  CLKXOR2X2M U38 ( .A(counter[1]), .B(N13), .Y(n24) );
  CLKXOR2X2M U39 ( .A(counter[0]), .B(N12), .Y(n23) );
  CLKXOR2X2M U40 ( .A(counter[6]), .B(N18), .Y(n22) );
  OR2X1M U41 ( .A(n9), .B(n11), .Y(n15) );
  NAND4X1M U42 ( .A(n26), .B(n27), .C(n28), .D(n29), .Y(n11) );
  XNOR2X1M U43 ( .A(counter[3]), .B(half[3]), .Y(n29) );
  AND2X1M U44 ( .A(N8), .B(N0), .Y(half[3]) );
  XNOR2X1M U45 ( .A(counter[4]), .B(half[4]), .Y(n28) );
  AND2X1M U46 ( .A(N9), .B(N0), .Y(half[4]) );
  XNOR2X1M U47 ( .A(counter[5]), .B(half[5]), .Y(n27) );
  AND2X1M U48 ( .A(N10), .B(N0), .Y(half[5]) );
  XNOR2X1M U49 ( .A(counter[6]), .B(half[6]), .Y(n26) );
  AND2X1M U50 ( .A(N11), .B(N0), .Y(half[6]) );
  AND2X1M U51 ( .A(i_div_ratio[0]), .B(N0), .Y(n10) );
  NAND4BX1M U52 ( .AN(counter[7]), .B(n30), .C(n31), .D(n32), .Y(n9) );
  XNOR2X1M U53 ( .A(counter[0]), .B(half[0]), .Y(n32) );
  AND2X1M U54 ( .A(N5), .B(N0), .Y(half[0]) );
  XNOR2X1M U55 ( .A(counter[1]), .B(half[1]), .Y(n31) );
  AND2X1M U56 ( .A(N6), .B(N0), .Y(half[1]) );
  XNOR2X1M U57 ( .A(counter[2]), .B(half[2]), .Y(n30) );
  AND2X1M U58 ( .A(N7), .B(N0), .Y(half[2]) );
  NOR4X1M U59 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n34) );
  NOR3X1M U60 ( .A(i_div_ratio[1]), .B(i_div_ratio[3]), .C(i_div_ratio[2]), 
        .Y(n33) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 ( Unsync_bus, bus_enable, CLK, RST, 
        sync_bus, enable_pulse );
  input [7:0] Unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST;
  output enable_pulse;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [2:0] in_reg;

  DFFRQX2M \in_reg_reg[2]  ( .D(in_reg[1]), .CK(CLK), .RN(RST), .Q(in_reg[2])
         );
  DFFRQX2M \in_reg_reg[1]  ( .D(in_reg[0]), .CK(CLK), .RN(RST), .Q(in_reg[1])
         );
  DFFRQX2M \sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(RST), .Q(sync_bus[7]) );
  DFFRQX2M \sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(RST), .Q(sync_bus[4]) );
  DFFRQX2M \sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(RST), .Q(sync_bus[5]) );
  DFFRQX2M \sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(RST), .Q(sync_bus[6]) );
  DFFRQX2M \sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(RST), .Q(sync_bus[3]) );
  DFFRQX2M \sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  DFFRQX2M \sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  DFFRQX2M \sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  DFFRQX2M enable_pulse_reg ( .D(n10), .CK(CLK), .RN(RST), .Q(enable_pulse) );
  DFFRQX2M \in_reg_reg[0]  ( .D(bus_enable), .CK(CLK), .RN(RST), .Q(in_reg[0])
         );
  INVX2M U3 ( .A(n1), .Y(n10) );
  NAND2BX2M U4 ( .AN(in_reg[2]), .B(in_reg[1]), .Y(n1) );
  AO22X1M U5 ( .A0(Unsync_bus[0]), .A1(n10), .B0(sync_bus[0]), .B1(n1), .Y(n2)
         );
  AO22X1M U6 ( .A0(Unsync_bus[1]), .A1(n10), .B0(sync_bus[1]), .B1(n1), .Y(n3)
         );
  AO22X1M U7 ( .A0(Unsync_bus[2]), .A1(n10), .B0(sync_bus[2]), .B1(n1), .Y(n4)
         );
  AO22X1M U8 ( .A0(Unsync_bus[3]), .A1(n10), .B0(sync_bus[3]), .B1(n1), .Y(n5)
         );
  AO22X1M U9 ( .A0(Unsync_bus[4]), .A1(n10), .B0(sync_bus[4]), .B1(n1), .Y(n6)
         );
  AO22X1M U10 ( .A0(Unsync_bus[5]), .A1(n10), .B0(sync_bus[5]), .B1(n1), .Y(n7) );
  AO22X1M U11 ( .A0(Unsync_bus[6]), .A1(n10), .B0(sync_bus[6]), .B1(n1), .Y(n8) );
  AO22X1M U12 ( .A0(Unsync_bus[7]), .A1(n10), .B0(sync_bus[7]), .B1(n1), .Y(n9) );
endmodule


module PULSE_GEN ( CLK, RST, LVL_SIG, PULSE_SIG );
  input CLK, RST, LVL_SIG;
  output PULSE_SIG;
  wire   PG, N1;

  DFFRQX2M PG_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(PG) );
  DFFRQX2M PULSE_SIG_reg ( .D(N1), .CK(CLK), .RN(RST), .Q(PULSE_SIG) );
  NOR2BX2M U3 ( .AN(LVL_SIG), .B(PG), .Y(N1) );
endmodule


module RST_SYNC_NUM_STAGES2_0 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \in_reg[0] ;

  DFFRQX2M \in_reg_reg[1]  ( .D(\in_reg[0] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \in_reg_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\in_reg[0] ) );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( CLK, RST, SYNC_RST );
  input CLK, RST;
  output SYNC_RST;
  wire   \in_reg[0] ;

  DFFRQX2M \in_reg_reg[1]  ( .D(\in_reg[0] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \in_reg_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\in_reg[0] ) );
endmodule


module SYS_TOP ( RST_N, UART_CLK, REF_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input RST_N, UART_CLK, REF_CLK, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   TX_CLK, RX_CLK, SYNC_RST_UART, busy, RX_OUT_V, TX_IN_V, OUT_VALID,
         SYNC_RX_V, Rd_Data_Valid, SYNC_RST_ref, FIFO_FULL, ALU_EN, Gate_EN,
         WrEn, Rd_En, WR_INC, ALU_CLK, RD_INC, n1, n2, n3, n4, n5, n6, n7, n8,
         n9;
  wire   [7:0] RD_DATA;
  wire   [7:0] REG2;
  wire   [7:0] RX_OUT_P;
  wire   [15:0] ALU_OUT;
  wire   [7:0] SYNC_RX_OUT;
  wire   [7:0] Rd_Data;
  wire   [3:0] ALU_FUN;
  wire   [3:0] Address;
  wire   [7:0] WrData;
  wire   [7:0] WR_DATA;
  wire   [7:0] REG0;
  wire   [7:0] REG1;
  wire   [7:0] REG3;
  wire   [2:0] RX_ratio;

  UART I0 ( .TX_CLK(TX_CLK), .RX_CLK(RX_CLK), .RST(n8), .TX_IN_P(RD_DATA), 
        .TX_IN_V(n1), .RX_IN_S(n2), .Prescale(REG2[7:2]), .PAR_EN(REG2[0]), 
        .PAR_TYP(REG2[1]), .TX_OUT_S(UART_TX_O), .busy(busy), .par_err(
        parity_error), .stp_err(framing_error), .RX_OUT_P(RX_OUT_P), 
        .RX_OUT_V(RX_OUT_V) );
  SYS_CTRL_DATAWIDTH8_FUN_WIDTH4_DEPTH16 I1 ( .ALU_OUT(ALU_OUT), .OUT_VALID(n7), .RX_P_DATA(SYNC_RX_OUT), .RX_D_VLD(SYNC_RX_V), .Rd_Data(Rd_Data), 
        .Rd_Data_Valid(Rd_Data_Valid), .CLK(REF_CLK), .RST(n5), .FIFO_FULL(
        FIFO_FULL), .ALU_EN(ALU_EN), .Gate_EN(Gate_EN), .ALU_FUN(ALU_FUN), 
        .Address(Address), .WrEn(WrEn), .Rd_En(Rd_En), .WrData(WrData), 
        .TX_P_DATA(WR_DATA), .TX_D_VLD(WR_INC) );
  RegFile_DATAWIDTH8_DEPTH16 I2 ( .WrData(WrData), .Address({Address[3:2], n4, 
        n3}), .WrEn(WrEn), .RdEn(Rd_En), .CLK(REF_CLK), .RST(n5), .RdData(
        Rd_Data), .RdData_Valid(Rd_Data_Valid), .REG0(REG0), .REG1(REG1), 
        .REG2(REG2), .REG3(REG3) );
  ALU_DATAWIDTH8_FUN_WIDTH4 I3 ( .A(REG0), .B(REG1), .ALU_FUN(ALU_FUN), 
        .Enable(ALU_EN), .CLK(ALU_CLK), .RST(n5), .ALU_OUT(ALU_OUT), 
        .OUT_VALID(OUT_VALID) );
  ASYNC_FIFO_DATA_WIDTH8 I4 ( .W_CLK(REF_CLK), .W_RST(n5), .W_INC(WR_INC), 
        .R_CLK(TX_CLK), .R_RST(n8), .R_INC(RD_INC), .WR_DATA(WR_DATA), 
        .RD_DATA(RD_DATA), .FULL(FIFO_FULL), .EMPTY(TX_IN_V) );
  CLK_GATE I5 ( .CLK_EN(Gate_EN), .CLK(REF_CLK), .GATED_CLK(ALU_CLK) );
  MUX_Prescale I6 ( .Prescale(REG2[7:2]), .i_div_ratio(RX_ratio) );
  ClkDiv_RATIO_DIV3 I7 ( .i_ref_clk(UART_CLK), .i_rst_n(n8), .i_clk_en(1'b1), 
        .i_div_ratio(RX_ratio), .o_div_clk(RX_CLK) );
  ClkDiv_RATIO_DIV8 I8 ( .i_ref_clk(UART_CLK), .i_rst_n(n8), .i_clk_en(1'b1), 
        .i_div_ratio(REG3), .o_div_clk(TX_CLK) );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 I9 ( .Unsync_bus(RX_OUT_P), .bus_enable(
        RX_OUT_V), .CLK(REF_CLK), .RST(n5), .sync_bus(SYNC_RX_OUT), 
        .enable_pulse(SYNC_RX_V) );
  PULSE_GEN I10 ( .CLK(TX_CLK), .RST(n8), .LVL_SIG(busy), .PULSE_SIG(RD_INC)
         );
  RST_SYNC_NUM_STAGES2_0 I11 ( .CLK(REF_CLK), .RST(RST_N), .SYNC_RST(
        SYNC_RST_ref) );
  RST_SYNC_NUM_STAGES2_1 I12 ( .CLK(UART_CLK), .RST(RST_N), .SYNC_RST(
        SYNC_RST_UART) );
  INVX4M U2 ( .A(n6), .Y(n5) );
  INVX2M U3 ( .A(TX_IN_V), .Y(n1) );
  BUFX2M U4 ( .A(Address[0]), .Y(n3) );
  BUFX2M U5 ( .A(Address[1]), .Y(n4) );
  BUFX2M U6 ( .A(OUT_VALID), .Y(n7) );
  BUFX2M U7 ( .A(UART_RX_IN), .Y(n2) );
  INVX2M U8 ( .A(SYNC_RST_ref), .Y(n6) );
  INVX4M U9 ( .A(n9), .Y(n8) );
  INVX2M U10 ( .A(SYNC_RST_UART), .Y(n9) );
endmodule

