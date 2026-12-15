module mux2to1(input sel, input [31:0] in0, in1, output [31:0] out_val);
    assign out_val = sel ? in1 : in0;
endmodule

module mux4to1(input [1:0] sel, input [31:0] in0, in1, in2, in3, output reg [31:0] out_val);
    always @(*) begin
        case(sel)
            2'b00: out_val = in0;
            2'b01: out_val = in1;
            2'b10: out_val = in2;
            2'b11: out_val = in3;
            default: out_val = 32'bx;
        endcase
    end
endmodule