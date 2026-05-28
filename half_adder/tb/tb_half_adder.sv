`timescale 1ns/1ps

module tb_half_adder;

    // Sinais do testbench
    logic a;
    logic b;
    logic y;
    logic cin;
    logic cout;

    // Instanciação do DUT (Device Under Test)
    half_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .y(y),
        .cout(cout)
    );

    // Geração do dump FSDB
    // 
    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, tb_half_adder);
    end

    // Estímulos
    initial begin
        a = 0; b = 0; cin = 0;  #10;
        a = 0; b = 0; cin = 1;  #10;
        a = 0; b = 1; cin = 0;  #10;
        a = 0; b = 1; cin = 1;  #10;
        a = 1; b = 0; cin = 0;  #10;
        a = 1; b = 0; cin = 1;  #10;
        a = 1; b = 1; cin = 0;  #10;
        a = 1; b = 1; cin = 1;  #10;
        $finish;
    end

endmodule