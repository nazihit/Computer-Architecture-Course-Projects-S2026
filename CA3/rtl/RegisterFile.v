module RegisterFile(
    input clk,
    input regWrite,
    input [4:0] readRegister1,
    input [4:0] readRegister2,
    input [4:0] writeRegister,
    input [31:0] writeData,
    output reg [31:0] readData1,
    output reg [31:0] readData2
);
    reg [31:0] registerFile [0:31];
    wire writeEnable;
    integer i;

    assign writeEnable = (regWrite == 1'b1) && (writeRegister != 5'd0);

    initial begin
        for (i = 0; i < 32; i = i + 1)
            registerFile[i] = 32'b0;
    end

    always @(negedge clk) begin
        if (writeEnable)
            registerFile[writeRegister] <= writeData;
    end

    always @(*) begin
        if (readRegister1 == 5'd0)
            readData1 = 32'b0;
        else if (writeEnable && (readRegister1 == writeRegister))
            readData1 = writeData;
        else
            readData1 = registerFile[readRegister1];

        if (readRegister2 == 5'd0)
            readData2 = 32'b0;
        else if (writeEnable && (readRegister2 == writeRegister))
            readData2 = writeData;
        else
            readData2 = registerFile[readRegister2];
    end
endmodule