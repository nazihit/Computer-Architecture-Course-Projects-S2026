
module data_mem(
    input clk,
    input wen,
    input  [31:0] address,
    input  [31:0] write_data,
    output [31:0] read_data
);
    reg [31:0] ram_storage [0:16383];
    integer i;

    initial begin
        for (i = 0; i < 16384; i = i + 1)
            ram_storage[i] = 32'b0;

        $readmemh("data.mem", ram_storage);
    end

    always @(posedge clk) begin
        if (wen)
            ram_storage[address[31:2]] <= write_data;
    end

    assign read_data = ram_storage[address[31:2]];
endmodule