module RegisterFile(input clk, input wen, input [4:0] addr_rs1, addr_rs2, addr_rd, input [31:0] data_in, output [31:0] data_rs1, data_rs2);
    reg [31:0] storage [0:31];
    integer i;
    initial begin
        for(i=0; i<32; i=i+1) storage[i] = 32'b0;
    end
    always @(posedge clk) begin
        if (wen && (addr_rd != 5'b0))
            storage[addr_rd] <= data_in;
    end
    assign data_rs1 = (addr_rs1 == 5'b0) ? 32'b0 : storage[addr_rs1];
    assign data_rs2 = (addr_rs2 == 5'b0) ? 32'b0 : storage[addr_rs2];
endmodule

