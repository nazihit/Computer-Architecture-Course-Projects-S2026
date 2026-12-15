`timescale 1ns/1ns
module TB();
    reg clk;
    reg rst;
    RISCV cpu (.clk(clk), .rst(rst));
    always #50 clk = ~clk;
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #120 rst = 1'b0;
        #500000;
        $write("Sorted array:");
        for (integer i = 128; i < 138; i = i + 1)
            $write(" %0d", $signed(cpu.DP.unified_mem.memory[i]));
        $display("");
        $finish;
    end
endmodule
