module HazardUnit(
    input [4:0] Rs1D, Rs2D, RdE, RdM, RdW, Rs1E, Rs2E,
    input [1:0] PCSrcE,
    input resultSrc0,
    input regWriteM, regWriteW,
    output reg [1:0] forwardAE, forwardBE,
    output reg stallF, stallD, flushD, flushE
);
    reg lwStall;
    reg pcRedirect;

    always @(*) begin
        forwardAE = 2'b00;
        if ((Rs1E != 5'b0) && (regWriteM == 1'b1) && (Rs1E == RdM))
            forwardAE = 2'b10;
        else if ((Rs1E != 5'b0) && (regWriteW == 1'b1) && (Rs1E == RdW))
            forwardAE = 2'b01;
    end

    always @(*) begin
        forwardBE = 2'b00;
        if ((Rs2E != 5'b0) && (regWriteM == 1'b1) && (Rs2E == RdM))
            forwardBE = 2'b10;
        else if ((Rs2E != 5'b0) && (regWriteW == 1'b1) && (Rs2E == RdW))
            forwardBE = 2'b01;
    end

    always @(*) begin
        lwStall = 1'b0;
        if (((Rs1D == RdE) || (Rs2D == RdE)) && (resultSrc0 == 1'b1))
            lwStall = 1'b1;
    end

    always @(*) begin
        pcRedirect = 1'b0;
        if ((PCSrcE == 2'b01) || (PCSrcE == 2'b10))
            pcRedirect = 1'b1;

        stallF = lwStall;
        stallD = lwStall;
        flushD = pcRedirect;
        flushE = lwStall || pcRedirect;
    end
endmodule