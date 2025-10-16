module stop_chk (
    input stp_chk_en,
    input sampled_bit,
    output stp_err
);

    assign stp_err = stp_chk_en & (~sampled_bit);
endmodule