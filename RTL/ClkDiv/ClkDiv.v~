module ClkDiv #(parameter RATIO_DIV = 8)(
    input i_ref_clk,
    input i_rst_n,
    input i_clk_en,
    input [RATIO_DIV-1:0] i_div_ratio,
    output o_div_clk
);

    wire i_clk_en_u = i_clk_en & (i_div_ratio != 'd0) & (i_div_ratio != 'd1);

    wire [RATIO_DIV-2:0] half = (i_clk_en_u) ? (i_div_ratio >> 1) - 1 : 'd0;
    
    wire [RATIO_DIV-2:0] half_for_odd = (i_clk_en_u) ? half + 1 : 'd0;
    
    wire odd = (i_clk_en_u) ? i_div_ratio[0] : 1'b0;
    
    reg [RATIO_DIV-1:0] counter;
    reg flag, div_clk_reg;

    always @(posedge i_ref_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            div_clk_reg <= 1'b0;
            counter <= 'd0;
            flag <= 1'd0;
        end

        else if (!odd && counter == half) begin
            div_clk_reg <= !div_clk_reg;
            counter <= 'd0;
        end

        else if ((odd && counter == half && !flag) || (odd && counter == half_for_odd && flag)) begin
            div_clk_reg <= !div_clk_reg;
            counter <= 'd0;
            flag <= ~flag;
        end

        else begin
            counter <= counter + 1;
        end
    end

    assign o_div_clk = (i_clk_en_u) ? div_clk_reg : i_ref_clk;
endmodule
