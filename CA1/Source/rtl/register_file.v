module register_file(input clk, input wen, input [4:0] addr_rs1, addr_rs2, addr_rd, input [31:0] data_in, output [31:0] data_rs1, data_rs2);
    reg [31:0] storage [0:31];
    initial storage[0] = 32'b0;
    always @(posedge clk) begin
        if (wen && (addr_rd != 5'b0)) begin
            storage[addr_rd] <= data_in;
        end
    end
    assign data_rs1 = storage[addr_rs1];
    assign data_rs2 = storage[addr_rs2];
endmodule