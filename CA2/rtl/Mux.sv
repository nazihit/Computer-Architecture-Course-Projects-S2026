module MUX3to1 (input [1:0] sel, input [31:0] in1, in2, in3, output reg [31:0] out);
    always @(*) begin
        case (sel)
            2'b00: out = in1;
            2'b01: out = in2;
            2'b10: out = in3;
            default: out = 32'b0;
        endcase
    end
endmodule

module MUX2to1 (input sel, input [31:0] in1, in2, output reg [31:0] out);
    always @(*) begin
        case (sel)
            1'b0: out = in1;
            1'b1: out = in2;
        endcase
    end
endmodule
