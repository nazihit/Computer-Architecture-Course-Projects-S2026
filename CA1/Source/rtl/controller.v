module controller(
    input [6:0] op,
    input [2:0] funct3,
    input funct7_b30,
    input Zero,
    input minus,
    output [1:0] PCSrc,
    output reg [1:0] ResultSrc,
    output reg MemWrite,
    output reg RegWrite,
    output reg ALUSrc,
    output reg [1:0] ImmSrc,
    output [2:0] ALUFunc
);
    reg [1:0] alu_mode;
    reg jal_sig, jalr_sig, branch_sig;
    reg branch_taken;

    always @(*) begin
        MemWrite   = 1'b0;
        RegWrite   = 1'b0;
        ALUSrc     = 1'b0;
        jal_sig    = 1'b0;
        jalr_sig   = 1'b0;
        branch_sig = 1'b0;
        ImmSrc     = 2'b00;
        ResultSrc  = 2'b00;
        alu_mode   = 2'b00;

        case(op)
            7'b0110011: begin
                RegWrite = 1'b1;
                alu_mode = 2'b10;
            end
            7'b0010011: begin
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
                alu_mode = 2'b11;
            end
            7'b0000011: begin
                RegWrite  = 1'b1;
                ALUSrc    = 1'b1;
                ResultSrc = 2'b01; 
                alu_mode  = 2'b00; 
            end
            7'b0100011: begin
                MemWrite = 1'b1;
                ALUSrc   = 1'b1;
                ImmSrc   = 2'b01; 
                alu_mode = 2'b00;
            end
            7'b1100111: begin
                RegWrite  = 1'b1;
                ALUSrc    = 1'b1;
                jalr_sig  = 1'b1;
                ResultSrc = 2'b10; 
                alu_mode  = 2'b00;
            end
            7'b1101111: begin
                RegWrite  = 1'b1;
                jal_sig   = 1'b1;
                ImmSrc    = 2'b11; 
                ResultSrc = 2'b10; 
            end
            7'b1100011: begin
                branch_sig = 1'b1;
                ImmSrc     = 2'b10; 
                alu_mode   = 2'b01; 
            end
        endcase
    end

    always @(*) begin
        case(funct3)
            3'b000:  branch_taken = Zero;
            3'b001:  branch_taken = ~Zero; 
            3'b100:  branch_taken = minus;
            3'b101:  branch_taken = Zero | ~minus;
            default: branch_taken = 1'b0;
        endcase
    end

    assign PCSrc = (jalr_sig) ? 2'b10 : ((jal_sig || (branch_sig && branch_taken)) ? 2'b01 : 2'b00);

    reg [2:0] alu_ctrl_wire;
    always @(*) begin
        case(alu_mode)
            2'b00: alu_ctrl_wire = 3'b000; 
            2'b01: alu_ctrl_wire = 3'b001;
            2'b10: begin       
                case(funct3)
                    3'b000: alu_ctrl_wire = funct7_b30 ? 3'b001 : 3'b000;
                    3'b111: alu_ctrl_wire = 3'b010;
                    3'b110: alu_ctrl_wire = 3'b011;
                    3'b010: alu_ctrl_wire = 3'b101; 
                    default: alu_ctrl_wire = 3'b000;
                endcase
            end
            2'b11: begin 
                case(funct3)
                    3'b000: alu_ctrl_wire = 3'b000; 
                    3'b100: alu_ctrl_wire = 3'b100;
                    3'b110: alu_ctrl_wire = 3'b011;
                    3'b010: alu_ctrl_wire = 3'b101;
                    default: alu_ctrl_wire = 3'b000;
                endcase
            end
        endcase
    end
    assign ALUFunc = alu_ctrl_wire;
endmodule
