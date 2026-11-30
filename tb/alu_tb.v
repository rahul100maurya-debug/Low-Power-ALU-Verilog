`timescale 1ns / 1ps

module alu_tb;

    localparam WIDTH = 16;

    reg  [WIDTH-1:0] a;
    reg  [WIDTH-1:0] b;
    reg  [2:0]       opcode;
    wire [WIDTH-1:0] result;
    wire             carry_out;
    wire             zero;
    wire             overflow;

    alu_low_power #(.WIDTH(WIDTH)) dut (
        .a(a),
        .b(b),
        .opcode(opcode),
        .result(result),
        .carry_out(carry_out),
        .zero(zero),
        .overflow(overflow)
    );

    initial begin
        a = 16'h0000; b = 16'h0000; opcode = 3'b000;
        #10;

        a = 16'd25; b = 16'd15; opcode = 3'b000; #10;
        $display("ADD: %0d + %0d = %0d | carry=%b ovf=%b zero=%b", a, b, result, carry_out, overflow, zero);

        a = 16'd50; b = 16'd20; opcode = 3'b001; #10;
        $display("SUB: %0d - %0d = %0d | zero=%b", a, b, result, zero);

        a = 16'hFF00; b = 16'h0F0F; opcode = 3'b010; #10;
        $display("AND: %h & %h = %h", a, b, result);

        a = 16'hA500; b = 16'h005A; opcode = 3'b011; #10;
        $display("OR : %h | %h = %h", a, b, result);

        a = 16'hAAAA; b = 16'h5555; opcode = 3'b100; #10;
        $display("XOR: %h ^ %h = %h", a, b, result);

        a = 16'h0003; b = 16'd4; opcode = 3'b101; #10;
        $display("SLL: %h << %0d = %h", a, b[3:0], result);

        a = 16'h0080; b = 16'd2; opcode = 3'b110; #10;
        $display("SRL: %h >> %0d = %h", a, b[3:0], result);

        a = -16'sd10; b = 16'sd5; opcode = 3'b111; #10;
        $display("SLT: %0d < %0d -> result=%0d", $signed(a), $signed(b), result);

        #10;
        $finish;
    end

endmodule
