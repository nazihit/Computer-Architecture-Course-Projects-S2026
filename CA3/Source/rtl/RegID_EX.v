module RegID_EX(
    input clk, rst, clr,
    input regWriteD, memWriteD, ALUSrcD,
    input  [1:0] jumpD, resultSrcD,
    input  [2:0] branchD, ALUControlD,
    input  [31:0] RD1D, RD2D, PCD, extImmD, PCPlus4D,
    input  [4:0] Rs1D, Rs2D, RdD,
    output reg regWriteE, memWriteE, ALUSrcE,
    output reg [1:0]  jumpE, resultSrcE,
    output reg [2:0]  branchE, ALUControlE,
    output reg [31:0] RD1E, RD2E, PCE, extImmE, PCPlus4E,
    output reg [4:0]  Rs1E, Rs2E, RdE
);
    always @(posedge clk or posedge rst) begin
        if (rst || clr) begin
            regWriteE <= 1'b0;
			memWriteE <= 1'b0;
            ALUSrcE <= 1'b0;
            ALUControlE<= 3'b0;
			RD1E <= 32'b0;
            RD2E <= 32'b0;
			PCE <= 32'b0;
            PCPlus4E <= 32'b0;
			extImmE <= 32'b0;
            Rs1E <= 5'b0;
			Rs2E <= 5'b0;
            RdE <= 5'b0;
			branchE <= 3'b0;
            jumpE <= 2'b0;
			resultSrcE <= 2'b0;
        end else begin
            regWriteE <= regWriteD;
			memWriteE <= memWriteD;
            ALUSrcE <= ALUSrcD;
            ALUControlE<= ALUControlD;
			RD1E <= RD1D;
            RD2E <= RD2D;
			PCE <= PCD;
            PCPlus4E <= PCPlus4D;
			extImmE <= extImmD;
            Rs1E <= Rs1D;
			Rs2E <= Rs2D;
            RdE <= RdD;
			branchE <= branchD;
            jumpE <= jumpD;
			resultSrcE <= resultSrcD;
        end
    end
endmodule