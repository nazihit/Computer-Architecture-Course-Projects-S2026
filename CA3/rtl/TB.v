`timescale 1ns/1ns
module TB();
    reg clk, rst;
    RISC_V cpu(.clk(clk), .rst(rst));
    always #50 clk = ~clk;
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #120 rst = 1'b0;
        #500000;
        $write("Sorted array:");
        for (integer i = 0; i < 10; i = i + 1)
            $write(" %0d", $signed(cpu.DP.DM.ram_storage[i]));
        $display("");
        $finish;
    end
endmodule
