module SYS_CTRL #(parameter DATAWIDTH = 8, FUN_WIDTH = 4, DEPTH = 16)(
    input [(2*DATAWIDTH)-1:0] ALU_OUT,
    input OUT_VALID,
    input [7:0] RX_P_DATA,
    input RX_D_VLD,
    input [DATAWIDTH-1:0] Rd_Data,
    input Rd_Data_Valid,
    input CLK,
    input RST,
    input FIFO_FULL,
    output reg ALU_EN,
    output reg Gate_EN,
    output reg [FUN_WIDTH-1:0] ALU_FUN,
    output reg [$clog2(DEPTH)-1:0] Address,
    output reg WrEn,
    output reg Rd_En,
    output reg [DATAWIDTH-1:0] WrData,
    output reg [7:0] TX_P_DATA,
    output reg TX_D_VLD,
    output reg clk_div_en
);

    localparam [3:0] IDLE = 4'd0,
                     RF_Wr_Addr = 4'd1,
                     RF_Wr_Data = 4'd2,
                     RF_Rd_Addr = 4'd3,
                     FIFO = 4'd4,
                     Operand_A = 4'd5,
                     Operand_B = 4'd6,
                     FUN = 4'd7,
                     ALU_OUT_L = 4'd8,
                     ALU_OUT_M = 4'd9;

    reg [3:0] C_S, N_S;
    
    reg [(2*DATAWIDTH)-1:0] ALU_OUT_REG;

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
                if (RX_P_DATA == 8'hAA && RX_D_VLD) begin
                    N_S = RF_Wr_Addr;
                end

                else if (RX_P_DATA == 8'hBB && RX_D_VLD) begin 
                    N_S = RF_Rd_Addr;
                end
                
                else if (RX_P_DATA == 8'hCC && RX_D_VLD) begin 
                    N_S = Operand_A;
                end

                else if (RX_P_DATA == 8'hDD && RX_D_VLD) begin
                    N_S = FUN;
                end

                else begin
                    N_S = IDLE;
                end
            end

            RF_Wr_Addr : begin
                if (RX_D_VLD) begin
                    N_S = RF_Wr_Data;
                end

                else begin
                    N_S = RF_Wr_Addr;
                end
            end

            RF_Wr_Data : begin
                if (RX_D_VLD) begin
                    N_S = IDLE;
                end

                else begin
                    N_S = RF_Wr_Data;
                end
            end

            RF_Rd_Addr : begin
                if (RX_D_VLD) begin
                    N_S = FIFO;
                end
                

                else begin
                    N_S = RF_Rd_Addr;
                end
            end

            FIFO : begin
                if (!FIFO_FULL && OUT_VALID) begin
                    N_S = ALU_OUT_L;
                end

                else if (!FIFO_FULL) begin
                    N_S = IDLE;
                end

                else begin
                    N_S = FIFO;
                end
            end

            Operand_A : begin
                if (RX_D_VLD) begin
                    N_S = Operand_B;
                end

                else begin
                    N_S = Operand_A;
                end
            end

            Operand_B : begin
                if (RX_D_VLD) begin
                    N_S = FUN;
                end

                else begin
                    N_S = Operand_B;
                end
            end

            FUN : begin
                if (RX_D_VLD) begin
                    N_S = FIFO;
                end

                else begin
                    N_S = FUN;
                end
            end

            ALU_OUT_L : begin
                N_S = ALU_OUT_M;
            end

            ALU_OUT_M : begin
                N_S = IDLE;
            end

            
            default : N_S = IDLE;        
        endcase
    end

    always @(*) begin
        
        ALU_EN = 1'd0;
        ALU_FUN = 'd0;
        WrEn = 1'd0;
        Rd_En = 1'd0;
        WrData = 'd0;
        Gate_EN = 1'd0;
        clk_div_en = 1'd1;
        TX_P_DATA = 'd0;
        TX_D_VLD = 1'd0;

        case (C_S)
            
            RF_Wr_Data : begin
                if (RX_D_VLD) begin                    
                    WrEn = 1'd1;
                    WrData = RX_P_DATA;
                end
            end

            RF_Rd_Addr : begin
                if (RX_D_VLD) begin
                    Rd_En = 1'd1;
                end
            end
            
            FIFO : begin
                Gate_EN = 1'd1;
                if (Rd_Data_Valid) begin
                    TX_P_DATA = Rd_Data;
                    TX_D_VLD = 1'd1;
                end
            end

            Operand_A : begin
                if (RX_D_VLD) begin
                    WrEn = 1'd1;
                    WrData = RX_P_DATA;
                end
            end

            Operand_B : begin
                if (RX_D_VLD) begin
                    WrEn = 1'd1;
                    WrData = RX_P_DATA;
                end
            end

            FUN : begin
                Gate_EN = 1'd1;
                if (RX_D_VLD) begin
                    ALU_FUN = RX_P_DATA;
                    ALU_EN = 1'd1;
                end
            end

            ALU_OUT_L : begin
                TX_P_DATA = ALU_OUT_REG[7:0];
                TX_D_VLD = 1'd1;
            end

            ALU_OUT_M : begin
                TX_P_DATA = ALU_OUT_REG[15:8];
                TX_D_VLD = 1'd1;
            end
        endcase
    end

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            ALU_OUT_REG <= 'd0;
        end

        else if (OUT_VALID) begin
            ALU_OUT_REG <= ALU_OUT;
        end
    end

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            Address <= 'd0;
        end

        else begin
            case (C_S)
                RF_Wr_Addr, RF_Rd_Addr : begin
                    if (RX_D_VLD) begin
                        Address <= RX_P_DATA;
                    end
                end

                Operand_A : begin
                    Address <= 'd0;
                end

                Operand_B : begin
                    Address <= 4'd1;
                end
            endcase
        end
    end
endmodule