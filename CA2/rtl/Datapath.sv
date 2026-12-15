module Datapath(
    input clk, rst,
    input PCEnable, AdrSrc, MemWrite, IRWrite, OldPcWrite, RegWrite,
    input [1:0] ImmSrc, AluSrcA, AluSrcB, ResultSrc,
    input [2:0] Alufunc,
    output zero, neg,
    output [6:0] Op,
    output [6:0] func7,
    output [2:0] func3
);
    wire [31:0] MuxResult, PCNext, AdrOut, A, B, OldPCOut, Instruction, MDROut;
    wire [31:0] RD1, RD2, ImmData, AInput, BInput, AluOutVal, OldAluOut;
    wire [31:0] MemDataOut;
    wire [4:0] rs1, rs2, rd;

    assign rs1   = Instruction[19:15];
    assign rs2   = Instruction[24:20];
    assign rd    = Instruction[11:7];
    assign func7 = Instruction[31:25];
    assign func3 = Instruction[14:12];
    assign Op    = Instruction[6:0];

    RegE PCReg(clk, rst, PCEnable, MuxResult, PCNext);
    MUX2to1 AdrMux(AdrSrc, PCNext, MuxResult, AdrOut);
    RegE OldPCReg(clk, rst, OldPcWrite, PCNext, OldPCOut);

    InstDatamem unified_mem (
        .clk(clk),
        .A(AdrOut),
        .WD(B),
        .WE(MemWrite),
        .RD(MemDataOut)
    );

    RegE IR(clk, rst, IRWrite, MemDataOut, Instruction);
    Reg MDR(clk, rst, MemDataOut, MDROut);

    RegisterFile registerFile(clk, RegWrite, rs1, rs2, rd, MuxResult, RD1, RD2);
    ImmExt ImmSel(Instruction, ImmSrc, ImmData);

    Reg AReg(clk, rst, RD1, A);
    Reg BReg(clk, rst, RD2, B);

    MUX3to1 AMux(AluSrcA, PCNext, OldPCOut, A, AInput);
    MUX3to1 BMux(AluSrcB, B, ImmData, 32'd4, BInput);

    ALU ALU_inst(AInput, BInput, Alufunc, neg, zero, AluOutVal);
    Reg ALUOutReg(clk, rst, AluOutVal, OldAluOut);
    MUX3to1 MuxResultInst(ResultSrc, OldAluOut, AluOutVal, MDROut, MuxResult);
endmodule

