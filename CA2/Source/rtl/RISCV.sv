module RISCV(input clk, input rst);
    wire [6:0] func7, op;
    wire [2:0] func3, ALUFunc;
    wire [1:0] immSrc, ALUSrcA, ALUSrcB, ResultSrc;
    wire neg, zero, PCEnable, AdrSrc, MemWrite, OldPCWrite, IRWrite, RegWrite;

    Controller CU(
        .clk(clk), .rst(rst), .op(op), .func3(func3), .func7(func7), .zero(zero), .neg(neg),
        .PCEnable(PCEnable), .AdrSrc(AdrSrc), .MemWrite(MemWrite), .OldPCWrite(OldPCWrite),
        .IRWrite(IRWrite), .RegWrite(RegWrite), .immSrc(immSrc), .AluSrcA(ALUSrcA),
        .AluSrcB(ALUSrcB), .Alufunc(ALUFunc), .ResultSrc(ResultSrc)
    );

    Datapath DP(
        .clk(clk), .rst(rst), .PCEnable(PCEnable), .AdrSrc(AdrSrc), .MemWrite(MemWrite),
        .IRWrite(IRWrite), .OldPcWrite(OldPCWrite), .RegWrite(RegWrite), .ImmSrc(immSrc),
        .AluSrcA(ALUSrcA), .AluSrcB(ALUSrcB), .Alufunc(ALUFunc), .ResultSrc(ResultSrc),
        .Op(op), .func7(func7), .func3(func3), .zero(zero), .neg(neg)
    );
endmodule
