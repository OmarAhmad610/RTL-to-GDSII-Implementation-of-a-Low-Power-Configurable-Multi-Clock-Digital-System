module Deserializer (
    input CLK,
    input RST,
    input sampled_bit,
    input deser_en,
    input [5:0] Prescale,
    input [4:0] edge_cnt,
    output reg [7:0] P_DATA
);

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            P_DATA <= 8'd0;
        end

        else if (deser_en && edge_cnt == Prescale - 1) begin
            P_DATA <= {sampled_bit, P_DATA[7:1]};
        end
    end
endmodule