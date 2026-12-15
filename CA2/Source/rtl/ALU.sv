module ALU(
    input [31:0] A, B,
    input [2:0] opc,
    output neg, zero,
    output reg [31:0] result
);
    always @(*) begin
        result = 32'd0;
        case(opc)
            3'b000 : result = A + B;
            3'b001 : result = A - B;
            3'b010 : result = A & B;
            3'b011 : result = A | B;
            3'b100 : result = A ^ B;
            3'b101 : result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
            default: result = 32'd0;
        endcase
    end

    assign zero = (result == 0) ? 1'b1 : 1'b0;
    assign neg  = result[31];
endmodule

module ALUControl(
    input [1:0] ALUOp,
    input [2:0] func3,
    input [6:0] func7,
    output reg [2:0] ALUControlOut
);
    wire [9:0] state;
    assign state = {func7, func3};

    always @(*) begin
        ALUControlOut = 3'b000;
        case(ALUOp)
            2'b00 : ALUControlOut = 3'b000;
            2'b01 : ALUControlOut = 3'b001;
            2'b10 : begin
                if (state == 10'd0)        ALUControlOut = 3'b000;
                else if (state == 10'd256) ALUControlOut = 3'b001;
                else if (state == 10'd7)   ALUControlOut = 3'b010;
                else if (state == 10'd6)   ALUControlOut = 3'b011;
                else if (state == 10'd2)   ALUControlOut = 3'b101;
                else begin
                    case(func3)
                        3'b000: ALUControlOut = 3'b000;
                        3'b100: ALUControlOut = 3'b100;
                        3'b110: ALUControlOut = 3'b011;
                        3'b010: ALUControlOut = 3'b101;
                        3'b111: ALUControlOut = 3'b010;
                        default: ALUControlOut = 3'b000;
                    endcase
                end
            end
            default: ALUControlOut = 3'b000;
        endcase
    end
endmodule
