module datapath(
    input clk,
    input rst,
    input RegWrite,
    input MemWrite,
    input ALUSrc,
    input [1:0] ResultSrc,
    input [1:0] PCSrc,
    input [2:0] ALUFunc,
    input [1:0] ImmSrc,
    output Zero,
    output minus,
    output [6:0] op_out,
    output [2:0] f3_out,
    output f7_out
);
    wire [31:0] pc_now, pc_next, pc_plus4, pc_target;
    wire [31:0] immediate, instruction, alu_result, mem_data, wb_data;
    wire [31:0] alu_in_a, alu_in_b, reg_out_b;

    reg32 pc_reg (.clk(clk), .rst(rst), .d_in(pc_next), .q_out(pc_now));
    mux4to1 pc_mux (.sel(PCSrc), .in0(pc_plus4), .in1(pc_target), .in2(alu_result), .in3(32'b0), .out_val(pc_next));
    adder pc_inc_4 (.num1(pc_now), .num2(32'd4), .res(pc_plus4));
    adder pc_inc_imm (.num1(pc_now), .num2(immediate), .res(pc_target));
    instruction_mem inst_mem_inst (.addr(pc_now), .inst(instruction));
    
    register_file reg_file_inst (
        .clk(clk),
        .wen(RegWrite),
        .addr_rs1(instruction[19:15]),
        .addr_rs2(instruction[24:20]),
        .addr_rd(instruction[11:7]),
        .data_in(wb_data),
        .data_rs1(alu_in_a),
        .data_rs2(reg_out_b)
    );

    imm_generator imm_gen_inst (.mode(ImmSrc), .Inst(instruction), .extended_val(immediate));
    mux2to1 alu_b_mux (.sel(ALUSrc), .in0(reg_out_b), .in1(immediate), .out_val(alu_in_b));
    alu_module alu_inst (.op_cmd(ALUFunc), .in_a(alu_in_a), .in_b(alu_in_b), .z_flag(Zero), .n_flag(minus), .alu_out(alu_result));
    data_mem data_mem_inst (.clk(clk), .wen(MemWrite), .address(alu_result), .write_data(reg_out_b), .read_data(mem_data));
    mux4to1 writeback_mux (.sel(ResultSrc), .in0(alu_result), .in1(mem_data), .in2(pc_plus4), .in3(32'b0), .out_val(wb_data));

    assign op_out = instruction[6:0];
    assign f3_out = instruction[14:12];
    assign f7_out = instruction[30];
endmodule