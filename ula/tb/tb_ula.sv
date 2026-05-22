
`timescale 1ns/1ps
module tb_ula;
    import operation_pkg::*;
    parameter WIDTH = 16;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;

    logic [2:0] op;
    logic [WIDTH-1:0] result;

    // =========================
    // DUT
    // =========================
    ula #(
        .WIDTH(WIDTH)
    ) dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result)
    );

    // Geração do dump FSDB
    // 
    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, tb_ula);
    end

    initial begin

        $display("Inicio da simulacao");

        a = 10;
        b = 5;
        op = NOP;
        #10
        $display("NOP  -> result = %0d", result);
        op = ADD;
        #10
        $display("ADD  -> result = %0d", result);
        op = SUB;
        #10
        $display("SUB  -> result = %0d", result);
        op = MULT;
        #10
        $display("MULT -> result = %0d", result);
        op = SHIFT_LEFT;
        #10
        $display("SHIFT_LEFT -> result = %0d", result);
        a = 10;
        b = 1;
        op = SHIFT_RIGHT;
        #10
        $display("SHIFT_RIGHT -> result = %0d", result);
        $finish;

    end

endmodule