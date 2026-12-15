`define S_T_ALU  2'b00
`define B_T_ALU  2'b01
`define R_T_ALU  2'b10
`define I_T_ALU  2'b11

`define ADD_OP  3'b000
`define SUB_OP  3'b001
`define AND_OP  3'b010
`define OR_OP   3'b011
`define SLT_OP  3'b101
`define XOR_OP  3'b100

module ALU_Controller(input [2:0] func3,input [1:0] ALUOp,input func7,output reg [2:0] ALUControl);
    always @(*) begin
        ALUControl = `ADD_OP;
        case (ALUOp)
            `S_T_ALU : ALUControl = `ADD_OP;
            `B_T_ALU : ALUControl = `SUB_OP;

            `R_T_ALU : begin
                case ({func7, func3})
                    4'b0000 : ALUControl = `ADD_OP;
                    4'b1000 : ALUControl = `SUB_OP;
                    4'b0111 : ALUControl = `AND_OP;
                    4'b0110 : ALUControl = `OR_OP;
                    4'b0010 : ALUControl = `SLT_OP;
                    4'b0100 : ALUControl = `XOR_OP;
                    default : ALUControl = `ADD_OP;
                endcase
            end

            `I_T_ALU : begin
                case (func3)
                    3'b000 : ALUControl = `ADD_OP;
                    3'b100 : ALUControl = `XOR_OP;
                    3'b110 : ALUControl = `OR_OP;
                    3'b111 : ALUControl = `AND_OP;
                    3'b010 : ALUControl = `SLT_OP;
                    default: ALUControl = `ADD_OP;
                endcase
            end

            default: ALUControl = `ADD_OP;
        endcase
    end
endmodule