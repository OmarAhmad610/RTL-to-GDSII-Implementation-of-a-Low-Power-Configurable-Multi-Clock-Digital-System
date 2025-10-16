module serializer (
    input CLK,
    input RST,
    input [7:0] P_DATA,
    input ser_en,
    input busy,
    input Data_Valid,
    output reg ser_done,
    output reg ser_data
);
    reg [7:0] in_reg; 
    reg [3:0] counter;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            ser_done <= 1'd0;
            ser_data <= 1'd0;
            in_reg <= 8'd0;
            counter <= 4'd0;
        end

        else if (Data_Valid && !busy) begin
            in_reg <= P_DATA;
        end

        else if (ser_en && counter == 4'd0) begin            
            ser_done <= 1'd0;
            ser_data <= in_reg[0];
            counter <= 4'd1;
        end

        else if (ser_en && counter < 4'd7) begin
            ser_data <= in_reg[counter];
            counter <= counter + 1;
        end

        else if (counter == 4'd7) begin
            ser_data <= in_reg[counter];
            ser_done <= 1'd1;
            counter <= 4'd9;
        end

        else begin
          ser_done <= 1'd0;
          counter <= 4'd0;
        end
    end
endmodule