`define S_T_ALU  2'b00
`define B_T_ALU  2'b01
`define R_T_ALU  2'b10
`define I_T_ALU  2'b11

`define NOB  3'b000
`define BEQ  3'b001
`define BNE  3'b010
`define BLT  3'b011
`define BGE  3'b100

`define NOJ  2'b00
`define JAL  2'b01
`define JALR 2'b10

`define R_T_OP    7'b0110011
`define I_T_OP    7'b0010011
`define S_T_OP    7'b0100011
`define B_T_OP    7'b1100011
`define J_T_OP    7'b1101111
`define LW_T_OP   7'b0000011
`define JALR_T_OP 7'b1100111

`define BEQ_F3 3'b000
`define BNE_F3 3'b001
`define BLT_F3 3'b100
`define BGE_F3 3'b101

module MainController(
    input  [6:0] op,
    input  [2:0] func3,
    output reg regWriteD, memWriteD, ALUSrcD,
    output reg [1:0] resultSrcD, jumpD, ALUOp,
    output reg [2:0] branchD, immSrcD
);
    always @(*) begin
        regWriteD = 1'b0;
        memWriteD = 1'b0;
        ALUSrcD = 1'b0;
        resultSrcD = 2'b00;
        jumpD = `NOJ;
        ALUOp = `S_T_ALU;
        branchD = `NOB;
        immSrcD = 3'b000;

        case (op)
            `R_T_OP: begin
                ALUOp = `R_T_ALU;
                regWriteD = 1'b1;
            end

            `I_T_OP: begin
                ALUOp = `I_T_ALU;
                regWriteD  = 1'b1;
                immSrcD = 3'b000;
                ALUSrcD = 1'b1;
                resultSrcD = 2'b00;
            end

            `S_T_OP: begin
                ALUOp = `S_T_ALU;
                memWriteD = 1'b1;
                immSrcD = 3'b001;
                ALUSrcD = 1'b1;
            end

            `B_T_OP: begin
                ALUOp = `B_T_ALU;
                immSrcD = 3'b010;

                case (func3)
                    `BEQ_F3 : branchD = `BEQ;
                    `BNE_F3 : branchD = `BNE;
                    `BLT_F3 : branchD = `BLT;
                    `BGE_F3 : branchD = `BGE;
                    default : branchD = `NOB;
                endcase
            end

            `J_T_OP: begin
                resultSrcD = 2'b10;
                immSrcD = 3'b011;
                jumpD = `JAL;
                regWriteD  = 1'b1;
            end

            `LW_T_OP: begin
                ALUOp = `S_T_ALU;
                regWriteD  = 1'b1;
                immSrcD = 3'b000;
                ALUSrcD = 1'b1;
                resultSrcD = 2'b01;
            end

            `JALR_T_OP: begin
                ALUOp = `S_T_ALU;
                regWriteD  = 1'b1;
                immSrcD = 3'b000;
                ALUSrcD = 1'b1;
                jumpD = `JALR;
                resultSrcD = 2'b10;
            end
            default: begin
            end
        endcase
    end
endmodule