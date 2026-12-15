`define NOB  3'b000
`define BEQ  3'b001
`define BNE  3'b010
`define BLT  3'b011
`define BGE  3'b100

`define NOJ  2'b00
`define JAL  2'b01
`define JALR 2'b10

module BranchController(input  [2:0] branchE,input neg, zero,output reg BranchTakenE);
    always @(*) begin
        BranchTakenE = 1'b0;

        case (branchE)
            `BEQ : if (zero == 1'b1)
                       BranchTakenE = 1'b1;
            `BNE : if (zero == 1'b0)
                       BranchTakenE = 1'b1;
            `BLT : if (neg == 1'b1)
                       BranchTakenE = 1'b1;
            `BGE : if ((zero == 1'b1) || (neg == 1'b0))
                       BranchTakenE = 1'b1;
            default: BranchTakenE = 1'b0;
        endcase
    end
endmodule