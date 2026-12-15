`define IF  4'd0
`define ID  4'd1
`define S1  4'd2
`define S2  4'd3
`define S3  4'd4
`define S4  4'd5
`define S5  4'd6
`define S6  4'd7
`define S7  4'd8
`define S8  4'd9
`define S9  4'd10
`define S10 4'd11
`define S11 4'd12
`define S12 4'd13

module MainController(
    input clk, rst,
    input [6:0] op,
    input [2:0] func3,
    input [6:0] func7,
    output reg AdrSrc, PCWrite, MemWrite,
    output reg [1:0] ALUOp, ResultSrc,
    output reg [1:0] AluSrcA, AluSrcB,
    output reg [1:0] ImmSrc,
    output reg RegWrite, IRWrite, OldPCWrite, PCWriteCond
);
    reg [3:0] ps, ns;

    always @(posedge clk or posedge rst) begin
        if (rst) ps <= `IF;
        else     ps <= ns;
    end

    always @(*) begin
        ns = `IF;
        case(ps)
            `IF  : ns = `ID;
            `ID  : begin
                case(op)
                    7'd99  : ns = `S1;  // B-Type
                    7'd35  : ns = `S2;  // S-Type (sw)
                    7'd19  : ns = `S3;  // I-Type
                    7'd51  : ns = `S4;  // R-Type
                    7'd111 : ns = `S5;  // jal
                    7'd103 : ns = `S6;  // jalr
                    7'd3   : ns = `S7;  // lw
                    default: ns = `ID;
                endcase
            end
            `S1  : ns = `IF;
            `S2  : ns = `S9;
            `S3  : ns = `S11;
            `S4  : ns = `S11;
            `S5  : ns = `S8;
            `S6  : ns = `S8;
            `S7  : ns = `S10;
            `S8  : ns = `S11;
            `S9  : ns = `IF;
            `S10 : ns = `S12;
            `S11 : ns = `IF;
            `S12 : ns = `IF;
            default: ns = `IF;
        endcase
    end

    always @(*) begin
        {AdrSrc, PCWrite, MemWrite} = 3'b000;
        ALUOp = 2'b00;
        ResultSrc = 2'b00;
        {AluSrcA, AluSrcB} = 4'b0000;
        ImmSrc = 2'b00;
        {RegWrite, PCWriteCond, IRWrite, OldPCWrite} = 4'b0000;

        case(ps)
            `IF: begin
                AdrSrc = 0; IRWrite = 1; OldPCWrite = 1;
                AluSrcA = 2'b00; AluSrcB = 2'b10; ALUOp = 2'b00;
                ResultSrc = 2'b01; PCWrite = 1;
            end
            `ID: begin
                AluSrcA = 2'b01; AluSrcB = 2'b01; ALUOp = 2'b00; ImmSrc = 2'b10;
            end
            `S1: begin
                AluSrcA = 2'b10; AluSrcB = 2'b00; ALUOp = 2'b01;
                ResultSrc = 2'b00; PCWriteCond = 1;
            end
            `S2: begin
                AluSrcA = 2'b10; AluSrcB = 2'b01; ALUOp = 2'b00; ImmSrc = 2'b01;
            end
            `S3: begin
                AluSrcA = 2'b10; AluSrcB = 2'b01; ALUOp = 2'b10; ImmSrc = 2'b00;
            end
            `S4: begin
                AluSrcA = 2'b10; AluSrcB = 2'b00; ALUOp = 2'b10;
            end
            `S5: begin
                AluSrcA = 2'b01; AluSrcB = 2'b01; ALUOp = 2'b00; ImmSrc = 2'b11;
            end
            `S6: begin
                AluSrcA = 2'b10; AluSrcB = 2'b01; ALUOp = 2'b00; ImmSrc = 2'b00;
            end
            `S7: begin
                AluSrcA = 2'b10; AluSrcB = 2'b01; ALUOp = 2'b00; ImmSrc = 2'b00;
            end
            `S8: begin
                AluSrcA = 2'b01; AluSrcB = 2'b10; ALUOp = 2'b00;
                ResultSrc = 2'b00; PCWrite = 1;
            end
            `S9: begin
                ResultSrc = 2'b00; AdrSrc = 1; MemWrite = 1;
            end
            `S10: begin
                ResultSrc = 2'b00; AdrSrc = 1;
            end
            `S11: begin
                ResultSrc = 2'b00; RegWrite = 1;
            end
            `S12: begin
                ResultSrc = 2'b10; RegWrite = 1;
            end
        endcase
    end
endmodule
