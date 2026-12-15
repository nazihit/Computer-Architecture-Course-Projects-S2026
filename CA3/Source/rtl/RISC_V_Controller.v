`define JAL  2'b01
`define JALR 2'b10

module RISC_V_Controller(
    input [6:0] op,
    input [2:0] func3,
    input func7,
    input [2:0] branchE,
    input [1:0] jumpE,
    input neg, zero,
    output ALUSrcD, memWriteD, regWriteD,
    output [1:0]  resultSrcD, jumpD,
    output [2:0]  ALUControlD, immSrcD, branchD,
    output reg [1:0] PCSrcE
);
    wire [1:0] ALUOp;
    wire BranchTakenE;

    MainController maindecoder(
        .op(op), .func3(func3),
        .regWriteD(regWriteD), .resultSrcD(resultSrcD),
        .memWriteD(memWriteD), .jumpD(jumpD),
        .branchD(branchD),     .ALUOp(ALUOp),
        .ALUSrcD(ALUSrcD),     .immSrcD(immSrcD)
    );

    ALU_Controller ALUdecoder(
        .func3(func3), .func7(func7),
        .ALUOp(ALUOp), .ALUControl(ALUControlD)
    );

    BranchController branchCtrl(
        .branchE(branchE),
        .neg(neg), .zero(zero),
        .BranchTakenE(BranchTakenE)
    );

    always @(*) begin
        PCSrcE = 2'b00;
        if (jumpE == `JALR)
            PCSrcE = 2'b10;
        else if ((jumpE == `JAL) || (BranchTakenE == 1'b1))
            PCSrcE = 2'b01;
    end
endmodule