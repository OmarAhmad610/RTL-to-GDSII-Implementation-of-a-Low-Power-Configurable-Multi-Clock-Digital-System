module RST_SYNC #(parameter NUM_STAGES = 2)(
    input CLK,
    input RST,
    output SYNC_RST
);

    reg [NUM_STAGES-1:0] in_reg;

    integer counter;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            in_reg <= 'd0;
        end
        
        else begin
            in_reg[0] <= 1'd1;
            for (counter = 0; counter < NUM_STAGES-1; counter = counter + 1) begin
                in_reg [counter+1] <= in_reg[counter];
            end
        end
    end

    assign SYNC_RST = in_reg[NUM_STAGES-1];
endmodule
