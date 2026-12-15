module imm_generator(input [1:0] mode, input [31:0] Inst, output reg [31:0] extended_val);
    always @(*) begin
        case(mode)
            2'b00: extended_val = {{20{Inst[31]}}, Inst[31:20]};
            2'b01: extended_val = {{20{Inst[31]}}, Inst[31:25], Inst[11:7]};
            2'b10: extended_val = {{19{Inst[31]}}, Inst[31], Inst[7], Inst[30:25], Inst[11:8], 1'b0};
            2'b11: extended_val = {{12{Inst[31]}}, Inst[19:12], Inst[20], Inst[30:21], 1'b0};
            default: extended_val = 32'b0;
        endcase
    end
endmodule