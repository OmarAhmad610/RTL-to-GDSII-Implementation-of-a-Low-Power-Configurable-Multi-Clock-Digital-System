module ALU #(parameter DATAWIDTH = 8, FUN_WIDTH = 4)(
    input [DATAWIDTH-1:0] A,
    input [DATAWIDTH-1:0] B,
    input [FUN_WIDTH-1:0] ALU_FUN,
    input Enable,
    input CLK,
    input RST,
    output reg [(2*DATAWIDTH)-1:0] ALU_OUT,
    output reg OUT_VALID
);
   
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            ALU_OUT <= 'd0;
            OUT_VALID <= 1'd0;
        end

        else if (Enable) begin
            OUT_VALID <= 1'd1;
            case (ALU_FUN)
                // addition 
                4'd0 : ALU_OUT <= A + B;
                // subtraction
                4'd1 : ALU_OUT <= A - B;
                // multiplication        
                4'd2 : ALU_OUT <= (A * B);
                // division
                4'd3 : ALU_OUT <= (B != 16'd0) ? (A / B) : 16'd0;
                // logical AND
                4'd4 : ALU_OUT <= (A & B);
                // logical OR
                4'd5 : ALU_OUT <= (A | B);
                // logical NAND
                4'd6 : ALU_OUT <= ~(A & B);
                // Logical NOR
                4'd7 : ALU_OUT <= ~(A | B);
                // Logical XOR
                4'd8 : ALU_OUT <= (A ^ B);
                // Logical XNOR
                4'd9 : ALU_OUT <= (A ~^ B);
                // equality comparison
                4'd10 : begin
                    if (A == B) begin
                        ALU_OUT <= 16'd1;
                    end
                    else begin
                        ALU_OUT <= 16'd0;
                    end
                end 
                // greater than comparison
                4'd11 : begin
                    if (A > B) begin
                        ALU_OUT <= 16'd2;
                    end
                    else begin
                        ALU_OUT <= 16'd0;
                    end
                end  
                // less than comparison
                4'd12 : begin
                    if (A < B) begin
                        ALU_OUT <= 16'd3;
                    end
                    else begin
                        ALU_OUT <= 16'd0;
                    end
                end          
                // shift right
                4'd13 : ALU_OUT <= (A >> 1);
                // shift left
                4'd14 : ALU_OUT <= (A << 1);
                // other cases
                default : ALU_OUT <= 16'd0;
            endcase
        end

        else begin
            ALU_OUT <= 'd0;
            OUT_VALID <= 1'd0;
        end
    end
endmodule