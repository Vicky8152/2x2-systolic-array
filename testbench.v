`timescale 1ns/1ps

module tb_pe;

reg clk;
reg reset;
reg enable;

reg signed [7:0] a_in;
reg signed [7:0] b_in;

wire signed [7:0] a_out;
wire signed [7:0] b_out;
wire signed [23:0] acc;

// Instantiate Processing Element
pe uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_in(a_in),
    .b_in(b_in),
    .a_out(a_out),
    .b_out(b_out),
    .acc(acc)
);

// Generate clock
always #5 clk = ~clk;

initial begin

    $dumpfile("pe_wave.vcd");
    $dumpvars(0, tb_pe);

    clk = 0;
    reset = 1;
    enable = 0;
    a_in = 0;
    b_in = 0;

    // Release reset and apply first input
    @(negedge clk);
    reset = 0;
    enable = 1;
    a_in = 5;
    b_in = 5;

    // Apply second input
    @(negedge clk);
    a_in = 5;
    b_in = 5;

    // Stop computation
    @(negedge clk);
    enable = 0;

    // Display final result
    @(negedge clk);
    $display("Final accumulator = %0d", acc);

    if (acc == 26)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $finish;

end

endmodule