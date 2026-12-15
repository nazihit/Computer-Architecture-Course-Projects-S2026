module instruction_mem(input  [31:0] addr,output [31:0] inst);
    reg [31:0] memory_blocks [0:16383];
    integer i;

    initial begin
        for (i = 0; i < 16384; i = i + 1)
            memory_blocks[i] = 32'b0;

        $readmemh("instructions.mem", memory_blocks);
    end

    assign inst = memory_blocks[addr[31:2]];
endmodule