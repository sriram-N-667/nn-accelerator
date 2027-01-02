// Multiply-accumulate unit. Full constraints: docs/mac.md
// Status: starter file, logic not written yet.

`timescale 1ns / 1ps

module mac (
    input  logic               clk,
    input  logic               reset,   // synchronous, highest priority
    input  logic               en,      // add a * b on this clock
    input  logic               clear,   // start a new sum
    input  logic signed [7:0]  a,
    input  logic signed [7:0]  b,
    output logic signed [31:0] acc
);

    // TODO 1: declare a signed 16-bit signal for the product

    // TODO 2: calculate the product (combinational)

    // TODO 3: clocked block that updates acc

endmodule
