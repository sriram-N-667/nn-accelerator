// Testbench for rtl/mac.sv. Expected values: docs/mac.md
// Status: starter file, checks not written yet.

`timescale 1ns / 1ps

module mac_tb;

    logic               clk = 0;
    logic               reset = 1;
    logic               en = 0;
    logic               clear = 0;
    logic signed [7:0]  a = 0;
    logic signed [7:0]  b = 0;
    logic signed [31:0] acc;

    mac dut (
        .clk   (clk),
        .reset (reset),
        .en    (en),
        .clear (clear),
        .a     (a),
        .b     (b),
        .acc   (acc)
    );

    always #5 clk = ~clk;

    // TODO 1: counters for passed and failed checks

    // TODO 2: a task that sets the inputs on the falling edge, waits for the
    //         next falling edge, then compares acc with the expected value (!==)

    initial begin
        $dumpfile("sim/mac.vcd");
        $dumpvars(0, mac_tb);

        // TODO 3: the 8-row sequence from docs/mac.md
        // TODO 4: reset while en is high
        // TODO 5: 784 x (-128 * -128), expected 12845056
        // TODO 6: 1,000 random inputs against a sum kept in this testbench
        // TODO 7: print the number of passes and failures

        $display("mac_tb: no checks written yet");
        $finish;
    end

endmodule
