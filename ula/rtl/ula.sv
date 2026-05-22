
 
`timescale 1ns/1ps
module ula #(
    parameter WIDTH = 8
)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic [2:0] op,
    output logic [WIDTH-1:0] result
);
    import operation_pkg::*;   
    always_comb begin

        case(op)
            NOP:         result = a + 0;
            ADD:         result = a + b;
            SUB:         result = a - b;
            MULT:        result = a * b;
            SHIFT_LEFT:  result = a << b;
            SHIFT_RIGHT: result = a >> b;
            default:     result = '0;
        endcase

    end

endmodule