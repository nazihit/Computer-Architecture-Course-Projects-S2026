module RISC_V_Datapath(
    input clk, rst,
    input regWriteD, memWriteD, ALUSrcD,
    input  [1:0] resultSrcD, jumpD,
    input [2:0] ALUControlD, branchD, immSrcD,
    input  [1:0] PCSrcE,
    output [6:0] op,
    output [2:0] func3,
    output func7,
    output [2:0] branchE_out,
    output [1:0] jumpE_out,
    output neg, zero
);

    wire regWriteW, regWriteM, memWriteM, regWriteE,
         ALUSrcE, memWriteE, flushE, stallF, stallD, flushD;

    wire [1:0]  resultSrcW, resultSrcM, jumpE_w, PCSrcE_unused, resultSrcE, forwardAE, forwardBE;
    wire [2:0]  branchE_w, ALUControlE;
    wire [4:0]  RdW, RdM, Rs1E, Rs2E, RdE, Rs1D, Rs2D, RdD;

    wire [31:0] ALUResultM, writeDataM, PCPlus4M, RDM,
                resultW, ALUResultW, PCPlus4W, RDW,
                RD1E, RD2E, PCE, SrcAE, SrcBE, writeDataE,
                PCTargetE, extImmE, PCPlus4E, ALUResultE,
                PCPlus4D, instrD, PCD, RD1D, RD2D, extImmD,
                PCF_Prime, PCF, instrF, PCPlus4F;


    assign op = instrD[6:0];
    assign RdD = instrD[11:7];
    assign func3 = instrD[14:12];
    assign Rs1D = instrD[19:15];
    assign Rs2D = instrD[24:20];
    assign func7 = instrD[30];
    assign branchE_out = branchE_w;
    assign jumpE_out = jumpE_w;


    Adder PCFAdder(.a(PCF), .b(32'd4), .w(PCPlus4F));

    Register PCreg(.in(PCF_Prime), .clk(clk), .en(~stallF), .rst(rst), .out(PCF));

    instruction_mem IM(.addr(PCF), .inst(instrF));

	Mux4to1 PCmux(
		.slc(PCSrcE), .a(PCPlus4F), .b(PCTargetE),
		.c({ALUResultE[31:1], 1'b0}), .d(32'b0),
		.w(PCF_Prime)
	);

    RegIF_ID regIFID(
        .clk(clk), .rst(rst), .en(~stallD), .clr(flushD),
        .PCF(PCF), .PCD(PCD),
        .PCPlus4F(PCPlus4F), .PCPlus4D(PCPlus4D),
        .instrF(instrF), .instrD(instrD)
    );


    RegisterFile RF(
        .clk(clk), .regWrite(regWriteW),
        .writeRegister(RdW), .writeData(resultW),
        .readData1(RD1D), .readData2(RD2D),
        .readRegister1(instrD[19:15]),
        .readRegister2(instrD[24:20])
    );

    ImmExtension Extend(
        .immSrc(immSrcD), .data(instrD[31:7]), .w(extImmD)
    );

    RegID_EX regIDEX(
        .clk(clk), .rst(rst), .clr(flushE),
        .regWriteD(regWriteD), .regWriteE(regWriteE),
        .PCD(PCD),.PCE(PCE),
        .Rs1D(Rs1D),.Rs1E(Rs1E),
        .Rs2D(Rs2D),.Rs2E(Rs2E),
        .RdD(RdD),.RdE(RdE),
        .RD1D(RD1D),.RD1E(RD1E),
        .RD2D(RD2D),.RD2E(RD2E),
        .resultSrcD(resultSrcD), .resultSrcE(resultSrcE),
        .memWriteD(memWriteD),.memWriteE(memWriteE),
        .jumpD(jumpD),.jumpE(jumpE_w),
        .branchD(branchD),.branchE(branchE_w),
        .ALUControlD(ALUControlD), .ALUControlE(ALUControlE),
        .ALUSrcD(ALUSrcD),.ALUSrcE(ALUSrcE),
        .extImmD(extImmD),.extImmE(extImmE),
        .PCPlus4D(PCPlus4D),.PCPlus4E(PCPlus4E)
    );



    Mux4to1 SrcAreg(
        .slc(forwardAE), .a(RD1E), .b(resultW),
        .c(ALUResultM), .d(32'b0), .w(SrcAE)
    );

    Mux4to1 BSrcBreg(
        .slc(forwardBE), .a(RD2E), .b(resultW),
        .c(ALUResultM), .d(32'b0), .w(writeDataE)
    );

    Mux2to1 SrcBreg(.slc(ALUSrcE), .a(writeDataE), .b(extImmE), .w(SrcBE));

    ALU ALU_Instance(
        .opc(ALUControlE), .a(SrcAE), .b(SrcBE),
        .zero(zero), .neg(neg), .w(ALUResultE)
    );

    Adder PCEAdder(.a(PCE), .b(extImmE), .w(PCTargetE));

    RegEX_MEM regEXMEM(
        .clk(clk), .rst(rst),
        .PCPlus4E(PCPlus4E), .PCPlus4M(PCPlus4M),
        .resultSrcE(resultSrcE), .resultSrcM(resultSrcM),
        .writeDataE(writeDataE), .writeDataM(writeDataM),
        .regWriteE(regWriteE),.regWriteM(regWriteM),
        .RdE(RdE),.RdM(RdM),
        .memWriteE(memWriteE), .memWriteM(memWriteM),
        .ALUResultE(ALUResultE), .ALUResultM(ALUResultM)
    );


    data_mem DM(
        .clk(clk),
        .wen(memWriteM),
        .address(ALUResultM),
        .write_data(writeDataM),
        .read_data(RDM)
    );

    RegMEM_WB regMEMWB(
        .clk(clk), .rst(rst),
        .regWriteM(regWriteM), .regWriteW(regWriteW),
        .ALUResultM(ALUResultM), .ALUResultW(ALUResultW),
        .RDM(RDM), .RDW(RDW),
        .RdM(RdM), .RdW(RdW),
        .resultSrcM(resultSrcM), .resultSrcW(resultSrcW),
        .PCPlus4M(PCPlus4M), .PCPlus4W(PCPlus4W)
    );



    Mux4to1 resMux(
        .slc(resultSrcW), .a(ALUResultW), .b(RDW),
        .c(PCPlus4W), .d(32'b0), .w(resultW)
    );


    HazardUnit hazard(
        .Rs1D(Rs1D), .Rs2D(Rs2D), .RdE(RdE), .RdM(RdM),
        .RdW(RdW),.Rs2E(Rs2E), .Rs1E(Rs1E),
        .stallF(stallF), .PCSrcE(PCSrcE),
        .resultSrc0(resultSrcE[0]),
        .regWriteW(regWriteW), .regWriteM(regWriteM),
        .stallD(stallD), .flushD(flushD), .flushE(flushE),
        .forwardAE(forwardAE), .forwardBE(forwardBE)
    );

endmodule