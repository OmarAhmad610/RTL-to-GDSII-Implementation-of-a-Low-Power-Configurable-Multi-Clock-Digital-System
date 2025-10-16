module strt_chk (
    input strt_chk_en,
    input sampled_bit,
    output strt_glitch
);

    assign strt_glitch = strt_chk_en & sampled_bit;
endmodule