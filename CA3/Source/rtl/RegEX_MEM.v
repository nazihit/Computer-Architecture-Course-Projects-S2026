module RegEX_MEM(
    input clk, rst,
    input regWriteE, memWriteE,
    input  [1:0] resultSrcE,
    input  [4:0] RdE,
    input  [31:0] ALUResultE, writeDataE, PCPlus4E,
    output reg regWriteM, memWriteM,
    output reg [1:0]  resultSrcM,
    output reg [4:0]  RdM,
    output reg [31:0] ALUResultM, writeDataM, PCPlus4M
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ALUResultM <= 32'b0;
			writeDataM <= 32'b0;
            PCPlus4M <= 32'b0;
            RdM <= 5'b0;
			memWriteM <= 1'b0;
            regWriteM <= 1'b0;
			resultSrcM <= 2'b0;
        end else begin
            ALUResultM <= ALUResultE;
			writeDataM <= writeDataE;
            PCPlus4M <= PCPlus4E;
			RdM <= RdE;
            memWriteM <= memWriteE;
			regWriteM <= regWriteE;
            resultSrcM <= resultSrcE;
        end
    end
endmodule