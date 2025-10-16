module FSM_RX (
    input CLK,
    input RST,
    input RX_IN,
    input PAR_EN,
    input [3:0] bit_cnt,
    input par_err,
    input strt_glitch,
    input stp_err,
    input [5:0] Prescale,
    input [4:0] edge_cnt,
    output reg enable,
    output reg par_chk_en,
    output reg strt_chk_en,
    output reg stp_chk_en,
    output reg deser_en,
    output reg data_valid
);
    localparam [4:0]
        IDLE = 5'b00001,
        START = 5'b00010,
        DATA = 5'b00100,
        PARITY = 5'b01000,
        STOP = 5'b10000;

    reg [4:0] C_S, N_S;

    always @(posedge CLK or negedge RST) begin
        if(!RST) begin
          C_S <= IDLE;
        end

        else begin
          C_S <= N_S;
        end
    end

    always @(*) begin
        case(C_S)
            IDLE : begin
                if (!RX_IN)  begin
                    N_S = START;
                end
                
                else begin
                    N_S = IDLE;
                end
            end

            START : begin
                if (!strt_glitch && edge_cnt == Prescale - 1) begin
                    N_S = DATA;
                end

                else if (strt_glitch && edge_cnt == Prescale - 1) begin
                    N_S = IDLE;
                end

                else begin
                    N_S = START;
                end

            end

            DATA : begin
                if (PAR_EN && edge_cnt == Prescale - 1 && bit_cnt == 4'd8) begin
                    N_S = PARITY;
                end

                else if (!PAR_EN && edge_cnt == Prescale - 1 && bit_cnt == 4'd8) begin
                    N_S = STOP;
                end

                else begin
                    N_S = DATA;
                end
            end

            PARITY : begin
                if (edge_cnt == Prescale - 1 && !par_err) begin
                    N_S = STOP;
                end

                else if (edge_cnt == Prescale - 1 && par_err) begin
                    N_S = IDLE;
                end
                else begin
                    N_S = PARITY;
                end
            end

            STOP : begin
                if (edge_cnt == Prescale - 1 && !RX_IN && !stp_err) begin
                    N_S = START;
                end

                else if (edge_cnt == Prescale - 1 && RX_IN) begin
                    N_S = IDLE;
                end

                else if (edge_cnt == Prescale - 1 && stp_err) begin
                    N_S = IDLE;
                end

                else begin
                    N_S = STOP;
                end
            end

            default : begin
                N_S = IDLE;
            end
        endcase
    end

    always @(*) begin
        case (C_S)
            IDLE : begin
                if (!RX_IN) begin
                    enable = 1'b1;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b0;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end
                
                else begin
                    enable = 1'b0;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b0;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end
                          
            end

            START : begin
                if (edge_cnt == Prescale - 1) begin
                    enable = 1'b1;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b1;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end

                else begin
                    enable = 1'b1;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b0;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end
            end

            DATA : begin
                enable = 1'b1;
                par_chk_en = 1'b0;
                strt_chk_en = 1'b0;
                stp_chk_en = 1'b0;
                deser_en = 1'b1;
                data_valid = 1'b0;
            end

            PARITY : begin
                if (edge_cnt > Prescale - 3) begin
                    if (edge_cnt == Prescale - 1 && !par_err) begin
                        enable = 1'b1;
                        par_chk_en = 1'b1;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b0;
                        deser_en = 1'b0;
                        data_valid = 1'b0;
                    end

                    else if (edge_cnt == Prescale - 1 && par_err) begin
                        enable = 1'b0;
                        par_chk_en = 1'b1;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b0;
                        deser_en = 1'b0;
                        data_valid = 1'b0;
                    end

                    else begin
                        enable = 1'b1;
                        par_chk_en = 1'b1;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b0;
                        deser_en = 1'b0;
                        data_valid = 1'b0;
                    end
                end

                else begin
                    enable = 1'b1;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b0;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end
            end

            STOP : begin
                if (edge_cnt > Prescale - 3) begin
                    if (edge_cnt == Prescale - 1 && !stp_err && !RX_IN) begin
                        enable = 1'b1;
                        par_chk_en = 1'b0;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b1;
                        deser_en = 1'b0;
                        data_valid = 1'b1;
                    end

                    else if (edge_cnt == Prescale - 1 && !stp_err && RX_IN) begin
                        enable = 1'b0;
                        par_chk_en = 1'b0;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b1;
                        deser_en = 1'b0;
                        data_valid = 1'b1;
                    end

                    else if (edge_cnt == Prescale - 1 && stp_err) begin
                        enable = 1'b0;
                        par_chk_en = 1'b0;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b1;
                        deser_en = 1'b0;
                        data_valid = 1'b0;
                    end

                    else begin
                        enable = 1'b1;
                        par_chk_en = 1'b0;
                        strt_chk_en = 1'b0;
                        stp_chk_en = 1'b1;
                        deser_en = 1'b0;
                        data_valid = 1'b0;
                    end
                end

                else begin
                    enable = 1'b1;
                    par_chk_en = 1'b0;
                    strt_chk_en = 1'b0;
                    stp_chk_en = 1'b0;
                    deser_en = 1'b0;
                    data_valid = 1'b0;
                end
            end

            default : begin
                enable = 1'b0;
                par_chk_en = 1'b0;
                strt_chk_en = 1'b0;
                stp_chk_en = 1'b0;
                deser_en = 1'b0;
                data_valid = 1'b0; 
            end
        endcase
    end
endmodule