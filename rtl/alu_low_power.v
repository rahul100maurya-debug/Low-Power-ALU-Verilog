`timescale 1ns / 1ps

module alu_low_power #(
    parameter WIDTH = 16
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [2:0]       opcode,
    output reg  [WIDTH-1:0] result,
    output reg              carry_out,
    output reg              zero,
    output reg              overflow
);

    localparam OP_ADD = 3'b000;
    localparam OP_SUB = 3'b001;
    localparam OP_AND = 3'b010;
    localparam OP_OR  = 3'b011;
    localparam OP_XOR = 3'b100;
    localparam OP_SLL = 3'b101;
    localparam OP_SRL = 3'b110;
    localparam OP_SLT = 3'b111;
  
    wire arith_en = (opcode == OP_ADD) || (opcode == OP_SUB) || (opcode == OP_SLT);
 
  wire sub_mode = (opcode == OP_SUB) || (opcode == OP_SLT); 
    wire [WIDTH-1:0] a_iso = arith_en ? a : {WIDTH{1'b0}};
    wire [WIDTH-1:0] b_iso = arith_en ? b : {WIDTH{1'b0}};

    wire [WIDTH-1:0] b_eff = sub_mode ? ~b_iso : b_iso;
    wire [WIDTH:0]   sum_ext = {1'b0, a_iso} + {1'b0, b_eff} + {{WIDTH{1'b0}}, sub_mode};
    wire [WIDTH-1:0] sum_res = sum_ext[WIDTH-1:0];
    wire             arith_carry = sum_ext[WIDTH];

    wire arith_ovf = (a_iso[WIDTH-1] == b_eff[WIDTH-1]) && (sum_res[WIDTH-1] != a_iso[WIDTH-1]);

    wire slt_bit = sum_res[WIDTH-1] ^ arith_ovf;

    always @(*) begin
        result    = {WIDTH{1'b0}};
        carry_out = 1'b0;
        overflow  = 1'b0;

        case (opcode)
            OP_ADD: begin
                result    = sum_res;
                carry_out = arith_carry;
                overflow  = arith_ovf;
            end
            OP_SUB: begin
                result    = sum_res;
                carry_out = arith_carry;
                overflow  = arith_ovf;
            end
            OP_AND: begin
                result = a & b;
            end
            OP_OR: begin
                result = a | b;
            end
            OP_XOR: begin
                result = a ^ b;
            end
            OP_SLL: begin
                result = a << b[3:0];
            end
            OP_SRL: begin
                result = a >> b[3:0];
            end
            OP_SLT: begin
                result = {{(WIDTH-1){1'b0}}, slt_bit};
            end
            default: begin
                result = {WIDTH{1'b0}};
            end
        endcase

        zero = (result == {WIDTH{1'b0}});
    end

endmodule
