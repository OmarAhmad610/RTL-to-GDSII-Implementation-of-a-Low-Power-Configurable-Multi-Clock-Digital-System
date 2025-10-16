module edge_bit_cnt (
    input CLK,
    input RST,
    input enable,
    input PAR_EN,
    input [5:0] Prescale, 
    output reg [3:0] bit_cnt,
    output reg [4:0] edge_cnt
);

    wire [3:0] frame = PAR_EN ? 4'd11 : 4'd10;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            bit_cnt  <= 4'd0;
            edge_cnt <= 5'd0;
        end
        else if (!enable) begin
            bit_cnt  <= 4'd0;
            edge_cnt <= 5'd0;
        end
        else if (edge_cnt == Prescale - 1 && bit_cnt == frame-1) begin
            bit_cnt  <= 4'd0;
            edge_cnt <= 5'd0;
        end
        else if (edge_cnt == Prescale - 1) begin
            edge_cnt <= 5'd0;
            bit_cnt  <= bit_cnt + 1;
        end
        else begin
            edge_cnt <= edge_cnt + 1;
        end
    end
endmodule