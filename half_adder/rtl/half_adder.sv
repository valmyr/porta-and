`timescale 1ns/1ps
module half_adder (
    input  logic cin,
    input  logic a,
    input  logic b,
    output logic y,
    output logic cout
);

    assign y = a & b & cin; // Saída AND dos três sinais
    assign cout = (a & b) | (cin & (a | b)); //
    //Saída de carry para um possível somador completo


endmodule
