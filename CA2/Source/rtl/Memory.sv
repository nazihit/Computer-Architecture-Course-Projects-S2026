module InstDatamem #(
    parameter SIZE        = 256,
    parameter DATA_OFFSET = 128
)(
    input clk,
    input [31:0] A, WD,
    input WE,
    output reg [31:0] RD
);
    reg [31:0] memory [0:SIZE-1];
    integer i;

    initial begin
        for (i = 0; i < SIZE; i = i + 1)
            memory[i] = 32'b0;
        $readmemh("InstData.txt", memory, 0);
    end

    always @(posedge clk) begin
        if (WE && (A >> 2) >= DATA_OFFSET)
            memory[A >> 2] <= WD;
    end

    always @(*) begin
        RD = memory[A >> 2];
    end

endmodule
