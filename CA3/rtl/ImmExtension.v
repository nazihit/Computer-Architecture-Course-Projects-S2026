`define I_IMM  3'b000
`define S_IMM  3'b001
`define B_IMM  3'b010
`define J_IMM  3'b011

module ImmExtension(input  [2:0]  immSrc, input  [24:0] data, output reg [31:0] w);
    always @(*) begin
        w = 32'b0;
        case (immSrc)
            `I_IMM : w = {{20{data[24]}}, data[24:13]};
            `S_IMM : w = {{20{data[24]}}, data[24:18], data[4:0]};
            `J_IMM : w = {{12{data[24]}}, data[12:5], data[13], data[23:14], 1'b0};
            `B_IMM : w = {{20{data[24]}}, data[0], data[23:18], data[4:1], 1'b0};
            default: w = 32'b0;
        endcase
    end
endmodule