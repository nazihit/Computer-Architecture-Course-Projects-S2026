
module instruction_mem(input [31:0] addr, output [31:0] inst);
    reg [31:0] memory_blocks [0:16383]; 

    initial begin
        $readmemh("instructions.mem", memory_blocks);
    end
    
    assign inst = memory_blocks[addr[31:2]]; 
endmodule