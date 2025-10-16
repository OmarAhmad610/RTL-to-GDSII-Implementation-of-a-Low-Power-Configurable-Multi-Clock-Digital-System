module RegFile #(parameter DATAWIDTH = 8, DEPTH = 16)(
    input [DATAWIDTH-1:0] WrData,
    input [$clog2(DEPTH)-1:0] Address,
    input WrEn,
    input RdEn,
    input CLK,
    input RST,
    output reg [DATAWIDTH-1:0] RdData,
    output reg RdData_Valid,
    output [DATAWIDTH-1:0] REG0,
    output [DATAWIDTH-1:0] REG1,
    output [DATAWIDTH-1:0] REG2,
    output [DATAWIDTH-1:0] REG3
);

    integer i;

    reg [DATAWIDTH-1:0] Reg_File [DEPTH-1:0];

    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            RdData <= 'd0;
            RdData_Valid <= 1'd0;
            for (i = 0; i < DEPTH; i = i + 1) begin
                if (i == 2) begin
                    Reg_File[i] <= 'b10000001;
                end

                else if (i == 3) begin
                    Reg_File[i] <= 'b00100000;
                end
                
                else begin
                Reg_File[i] <= 'd0;
                end
            end           
        end

        else if (WrEn && !RdEn) begin
            Reg_File[Address] <= WrData;
        end
        
        else if (!WrEn && RdEn) begin
            RdData_Valid <= 1'd1;
            RdData <= Reg_File[Address];
        end

        else begin
            RdData_Valid <= 1'd0;
        end
    end

    assign REG0 = Reg_File[0];
    assign REG1 = Reg_File[1];
    assign REG2 = Reg_File[2];
    assign REG3 = Reg_File[3];
endmodule