module riscv_cpu(input clk, input rst);
    wire [6:0] opcode;
    wire [2:0] funct3;
    wire funct7_bit;
    wire Zero, minus; 
    wire RegWrite, MemWrite, ALUSrc;
    wire [1:0] PCSrc, ResultSrc; 
    wire [1:0] ImmSrc;
    wire [2:0] ALUFunc;

    controller control_unit (
        .op(opcode),
        .funct3(funct3),
        .funct7_b30(funct7_bit),
        .Zero(Zero),
        .minus(minus),
        .PCSrc(PCSrc),
        .ResultSrc(ResultSrc),
        .MemWrite(MemWrite),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .ImmSrc(ImmSrc),
        .ALUFunc(ALUFunc)
    );

    datapath datapath_unit (
        .clk(clk),
        .rst(rst),
        .RegWrite(RegWrite),
        .MemWrite(MemWrite),
        .ALUSrc(ALUSrc),
        .ResultSrc(ResultSrc),
        .PCSrc(PCSrc),
        .ALUFunc(ALUFunc),
        .ImmSrc(ImmSrc),
        .Zero(Zero),
        .minus(minus),
        .op_out(opcode),
        .f3_out(funct3),
        .f7_out(funct7_bit)
    );
endmodule