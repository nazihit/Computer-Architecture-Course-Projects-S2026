module Mux2to1 #(parameter N = 32)(input slc, input  [N-1:0] a, b, output reg [N-1:0] w);
    always @(*) begin
        w = {N{1'b0}};
        case (slc)
            1'b0   : w = a;
            1'b1   : w = b;
            default: w = {N{1'b0}};
        endcase
    end
endmodule

module Mux4to1 #(parameter N = 32)(
    input  [1:0]   slc,
    input  [N-1:0] a, b, c, d,
    output reg [N-1:0] w
);
    always @(*) begin
        w = {N{1'b0}};
        case (slc)
            2'b00 : w = a;
            2'b01 : w = b;
            2'b10 : w = c;
            2'b11 : w = d;
            default: w = {N{1'b0}};
        endcase
    end
endmodule