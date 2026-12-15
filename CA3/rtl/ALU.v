module ALU(input  [2:0] opc,input  signed [31:0] a, b,output zero, neg,output reg signed [31:0] w);
    always @(*) begin
        w = 32'sd0;
        case (opc)
            3'b000 : w = a + b;
            3'b001 : w = a - b;
            3'b010 : w = a & b;
            3'b011 : w = a | b;
            3'b101 : w = (a < b) ? 32'sd1 : 32'sd0;
            3'b100 : w = a ^ b;
            default: w = 32'sd0;
        endcase
    end
    assign zero = (w == 32'sd0);
    assign neg  = (opc == 3'b001) ? ($signed(a) < $signed(b)) : w[31];
endmodule