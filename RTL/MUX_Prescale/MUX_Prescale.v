module MUX_Prescale (
    input [5:0] Prescale,
    output reg [2:0] i_div_ratio
);

    always @(*) begin
        case (Prescale)
            6'd8 : i_div_ratio = 3'd4;
            6'd16 : i_div_ratio = 3'd2;
            6'd32 : i_div_ratio = 3'd1;
            default : i_div_ratio = 3'd1;
        endcase
    end
endmodule