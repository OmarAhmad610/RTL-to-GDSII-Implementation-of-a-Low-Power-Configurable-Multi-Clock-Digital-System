module FSM_TX (CLK, RST, Data_Valid, PAR_EN, ser_done, ser_en, mux_sel, busy);
    input CLK;
    input RST;
    input Data_Valid;
    input PAR_EN;
    input ser_done;
    output reg ser_en;
    output reg [1:0] mux_sel;
    output reg busy;

    reg [4:0] C_S, N_S;

    localparam [4:0] IDLE = 5'b00001, START = 5'b00010, DATA = 5'b00100, PARITY = 5'b01000, STOP = 5'b10000;

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            C_S <= IDLE;
        end
        else begin
            C_S <= N_S;
        end
    end

    always @(*) begin       
      
        case (C_S)
            IDLE : begin
                if (Data_Valid) begin
                    N_S = START;
                end

                else begin
                    N_S = IDLE;
                end
            end

            START : begin
                N_S = DATA;
            end

            DATA : begin
                if (ser_done && !PAR_EN) begin
                    N_S = STOP;
                end

                else if (ser_done && PAR_EN) begin
                    N_S = PARITY;
                end

                else begin
                    N_S = DATA;
                end
            end

            PARITY : begin
                N_S = STOP;
            end

            STOP : begin
              N_S = IDLE;
            end

            default : begin
                N_S = IDLE;
            end
        endcase
    end

    always @(*) begin
        case (C_S)
            IDLE : begin
                ser_en = 1'd0;
                busy = 1'd0;
                mux_sel = 2'd1;
            end

            START : begin
                ser_en = 1'd1;
                busy = 1'd1;
                mux_sel = 2'd0;
            end

            DATA : begin
                if (ser_done) begin
                    ser_en = 1'd0;
                    busy = 1'd1;
                    mux_sel = 2'd2;
                end

                else begin
                    ser_en = 1'd1;
                    busy = 1'd1;
                    mux_sel = 2'd2;
                end
            end

            PARITY : begin
                ser_en = 1'd0;
                busy = 1'd1;
                mux_sel = 2'd3;                   
            end

            STOP : begin
                ser_en = 1'd0;
                busy = 1'd1;
                mux_sel = 2'd1;
            end

            default : begin
                ser_en = 1'd0;
                busy = 1'd0;
                mux_sel = 2'd1;
            end
        endcase
    end
endmodule