module DATA_SYNC #(parameter NUM_STAGES = 2, BUS_WIDTH = 8)(
    input [BUS_WIDTH-1:0] Unsync_bus,
    input bus_enable,
    input CLK,
    input RST,
    output reg [BUS_WIDTH-1:0] sync_bus,
    output reg enable_pulse
);

    reg [NUM_STAGES:0] in_reg;
    wire PG;

    integer counter;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            in_reg <= 'd0;
        end
        
        else begin
            in_reg [0] <= bus_enable;
            for (counter = 'd0; counter < NUM_STAGES; counter = counter + 1) begin
                in_reg [counter + 1] <= in_reg [counter];
            end
        end
    end

    assign PG = in_reg[NUM_STAGES-1] & !in_reg[NUM_STAGES];

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            enable_pulse <= 1'd0;
            sync_bus <= 'd0;
        end
        else begin
            enable_pulse <= PG;
            sync_bus <= (PG) ? Unsync_bus : sync_bus;
        end
    end
endmodule