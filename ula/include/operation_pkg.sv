`timescale 1ns/1ps
package operation_pkg;
typedef enum logic [2:0] {
    NOP        = 3'b000,
    ADD        = 3'b001,
    SUB        = 3'b010,
    MULT       = 3'b011,
    SHIFT_LEFT = 3'b100,
    SHIFT_RIGHT= 3'b101
} operation_t;
endpackage
