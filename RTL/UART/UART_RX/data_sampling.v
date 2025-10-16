module data_sampling (
    input CLK,
    input RST,
    input RX_IN,
    input [5:0] Prescale,
    input enable,
    input [4:0] edge_cnt,
    output reg sampled_bit
);
    
    wire [4:0] mid = (Prescale >> 1) - 1;
    reg [2:0] int;

    always @(posedge CLK or negedge RST) begin
        if(!RST) begin
            int <= 3'd0;
        end

        else if (enable && (edge_cnt == (mid-1))) begin
            int [0] <= RX_IN;
        end

        else if (enable && (edge_cnt == (mid))) begin
            int[1] <= RX_IN;
        end

        else if (enable && (edge_cnt == (mid+1))) begin
            int[2] <= RX_IN;
        end
    end

    always @(posedge CLK or negedge RST) begin
        if(!RST) begin
            sampled_bit <= 1'b0;
        end

        else begin
            sampled_bit <= ((int[2] & int[1]) | (int[2] & int[0]) | (int[1] & int[0]));
        end
    end
endmodule