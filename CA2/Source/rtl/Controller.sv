module Controller(
    input clk, rst,
    input [6:0] op,
    input [2:0] func3,
    input [6:0] func7,
    input zero, neg,
    output PCEnable, AdrSrc, MemWrite, IRWrite, OldPCWrite, RegWrite,
    output [1:0] immSrc, AluSrcA, AluSrcB, ResultSrc,
    output [2:0] Alufunc
);
    wire [1:0] ALUOp;
    wire PCWriteCond, BSel, PCWrite;

    MainController mainController(
        .clk(clk), .rst(rst), .op(op), .func3(func3), .func7(func7),
        .AdrSrc(AdrSrc), .PCWrite(PCWrite), .ResultSrc(ResultSrc), .MemWrite(MemWrite),
        .ALUOp(ALUOp), .AluSrcA(AluSrcA), .AluSrcB(AluSrcB), .ImmSrc(immSrc),
        .RegWrite(RegWrite), .IRWrite(IRWrite), .OldPCWrite(OldPCWrite), .PCWriteCond(PCWriteCond)
    );

    ALUControl ALUCont(
        .ALUOp(ALUOp), .func3(func3), .func7(func7), .ALUControlOut(Alufunc)
    );

    BranchController BTControl(
        .func3(func3), .branch(PCWriteCond), .neg(neg), .zero(zero), .w(BSel)
    );

    assign PCEnable = (PCWrite | BSel);
endmodule
