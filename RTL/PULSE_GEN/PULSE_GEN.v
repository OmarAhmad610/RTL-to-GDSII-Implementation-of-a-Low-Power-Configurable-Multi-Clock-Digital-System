module PULSE_GEN(
    input CLK,
    input RST,
    input LVL_SIG,
    output reg PULSE_SIG
);

    reg PG; 

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            PG <= 1'd0;
            PULSE_SIG <= 1'd0;
        end
        else begin
            PG <= LVL_SIG;
            PULSE_SIG <= !PG & LVL_SIG;
        end
    end
endmodule