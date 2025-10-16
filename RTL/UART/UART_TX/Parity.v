module Parity(CLK, RST, P_DATA, Data_Valid, PAR_TYP, PAR_EN,busy, par_bit);
    input CLK;
    input RST;
    input [7:0] P_DATA;
    input Data_Valid;
    input PAR_TYP;
    input PAR_EN;
    input busy;
    output reg par_bit;

    reg [7:0] in_reg;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            par_bit <= 1'b0;
            in_reg <= 8'd0;
        end
        
        else if (Data_Valid && !busy) begin
            in_reg <= P_DATA;
        end

        else if (PAR_EN && PAR_TYP) begin
            par_bit <= ~^in_reg;
        end

        else if (PAR_EN && !PAR_TYP) begin
            par_bit <= ^in_reg;
        end
    end
endmodule