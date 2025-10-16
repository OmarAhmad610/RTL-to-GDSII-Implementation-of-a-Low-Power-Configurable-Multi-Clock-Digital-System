module FIFO_MEM_CNTRL #(parameter DATA_WIDTH = 8)(
    input W_CLK,
    input W_RST,
    input W_INC,
    input FULL,
    input [DATA_WIDTH-1:0] WR_DATA,
    input [2:0] waddr,
    input [2:0] raddr,
    output [DATA_WIDTH-1:0] RD_DATA
);

    reg [DATA_WIDTH-1:0] MEM [0:7];

    wire wclken = W_INC & !FULL;

    integer i;

    assign RD_DATA = MEM[raddr];

    always @(posedge W_CLK or negedge W_RST) begin
        if (!W_RST) begin
            for (i = 0; i < 8; i = i + 1) begin
                MEM [i] <= 'd0;
            end
        end

        else if (wclken) begin
            MEM [waddr] <= WR_DATA;
        end
    end
endmodule
