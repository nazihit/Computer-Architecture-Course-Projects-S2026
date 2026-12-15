module data_mem(input clk, input wen, input [31:0] address, input [31:0] write_data, output [31:0] read_data);
    reg [31:0] ram_storage [0:16383];

    initial begin
        $readmemh("data.mem", ram_storage);
    end
    
    always @(posedge clk) begin
        if (wen) begin
            ram_storage[address[31:2]] <= write_data;
        end
    end
    
    assign read_data = ram_storage[address[31:2]];
endmodule