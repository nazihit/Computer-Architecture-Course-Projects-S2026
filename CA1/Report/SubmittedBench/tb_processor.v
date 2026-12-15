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
        $stop;
    end
endmodule