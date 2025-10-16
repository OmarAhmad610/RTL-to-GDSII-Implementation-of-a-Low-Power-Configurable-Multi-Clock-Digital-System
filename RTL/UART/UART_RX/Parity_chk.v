module  Parity_chk(
    input par_chk_en,
    input PAR_TYP,
    input sampled_bit,
    input [7:0] P_DATA,
    output par_err
);

    wire exp = (PAR_TYP) ? ~^P_DATA : ^P_DATA;
    assign par_err = par_chk_en & (sampled_bit != exp);    
endmodule