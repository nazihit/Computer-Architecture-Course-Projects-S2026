module alu_module(input [2:0] op_cmd, input signed [31:0] in_a, in_b, output z_flag, n_flag, output reg signed [31:0] alu_out);
    always @(*) begin
        case (op_cmd)
            3'b000:  alu_out = in_a + in_b;
            3'b001:  alu_out = in_a - in_b;
            3'b010:  alu_out = in_a & in_b;
            3'b011:  alu_out = in_a | in_b;
            3'b100:  alu_out = in_a ^ in_b;
            3'b101:  alu_out = (in_a < in_b) ? 32'd1 : 32'd0;
            default: alu_out = 32'b0;
        endcase
    end
    assign z_flag = (alu_out == 32'b0);
    assign n_flag = alu_out[31];
endmodule