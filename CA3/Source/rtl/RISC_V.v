
module RISC_V(input clk, input rst);

    wire ALUSrcD, memWriteD, regWriteD, func7;
    wire [1:0] resultSrcD, jumpD, PCSrcE;
    wire [2:0] immSrcD, branchD, func3, ALUControlD;
    wire [6:0] op;
    wire [2:0] branchE;
    wire [1:0] jumpE;
    wire neg, zero;

    RISC_V_Controller CU(
        .op(op), .func3(func3), .func7(func7),
        .branchE(branchE), .jumpE(jumpE),
        .neg(neg), .zero(zero),
        .regWriteD(regWriteD), .resultSrcD(resultSrcD),
        .memWriteD(memWriteD), .jumpD(jumpD),
        .branchD(branchD), .ALUControlD(ALUControlD),
        .ALUSrcD(ALUSrcD), .immSrcD(immSrcD),
        .PCSrcE(PCSrcE)
    );

    RISC_V_Datapath DP(
        .clk(clk), .rst(rst),
        .regWriteD(regWriteD), .memWriteD(memWriteD),
        .jumpD(jumpD), .func3(func3),
        .branchD(branchD), .immSrcD(immSrcD),
        .ALUControlD(ALUControlD),
        .ALUSrcD(ALUSrcD), .func7(func7),
        .resultSrcD(resultSrcD), .op(op),
        .PCSrcE(PCSrcE),
        .branchE_out(branchE), .jumpE_out(jumpE),
        .neg(neg), .zero(zero)
    );

endmodule