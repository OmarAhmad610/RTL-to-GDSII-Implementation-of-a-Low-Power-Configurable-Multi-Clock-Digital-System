module CLK_GATE (
    input CLK_EN,
    input CLK,
    output GATED_CLK
);

    reg latch;

    TLATNCAX12M U0_TLATNCAX12M (
        .E(CLK_EN),
        .CK(CLK),
        .ECK(GATED_CLK)
    );

/*    always @(*) begin
        if (!CLK) begin
            latch <= CLK_EN;
        end
    end

    assign GATED_CLK = latch & CLK;*/
endmodule
