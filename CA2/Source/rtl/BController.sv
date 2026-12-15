module BranchController(
    input [2:0] func3,
    input branch, neg, zero,
    output reg w
);
    always @(*) begin
        case(func3)
            3'b000 : w = branch & zero;
            3'b001 : w = branch & ~zero;
            3'b100 : w = branch & neg;
            3'b101 : w = branch & (zero | ~neg);
            default: w = 1'b0;
        endcase
    end
endmodule
