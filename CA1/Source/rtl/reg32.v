module reg32(input clk, input rst, input [31:0] d_in, output reg [31:0] q_out);
    always @(posedge clk or posedge rst) begin
        if (rst) q_out <= 32'b0;
        else     q_out <= d_in;
    end
endmodule