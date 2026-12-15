module tb_processor();
    reg clk;
    reg rst;
    riscv_cpu cpu_inst (
        .clk(clk), 
        .rst(rst)
    );
    always #5 clk = ~clk;
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #10 rst = 1'b0;
        #200000;
        $write("Sorted array:");
        for (integer i = 0; i < 10; i = i + 1)
            $write(" %0d", $signed(cpu_inst.datapath_unit.data_mem_inst.ram_storage[i]));
        $display("");
        $finish;
    end
endmodule
