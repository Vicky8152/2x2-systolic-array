`timescale 1ns/1ps

module tb_systolic;

reg clk, reset, enable;

reg signed [7:0] a_row0, a_row1;
reg signed [7:0] b_col0, b_col1;

wire signed [23:0] c00, c01, c10, c11;

// Matrix input values from Python
reg signed [7:0] A00, A01, A10, A11;
reg signed [7:0] B00, B01, B10, B11;

systolic_array uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_row0(a_row0),
    .a_row1(a_row1),
    .b_col0(b_col0),
    .b_col1(b_col1),
    .c00(c00),
    .c01(c01),
    .c10(c10),
    .c11(c11)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    // Read values passed by Python
    if (!$value$plusargs("A00=%d", A00) ||
        !$value$plusargs("A01=%d", A01) ||
        !$value$plusargs("A10=%d", A10) ||
        !$value$plusargs("A11=%d", A11) ||
        !$value$plusargs("B00=%d", B00) ||
        !$value$plusargs("B01=%d", B01) ||
        !$value$plusargs("B10=%d", B10) ||
        !$value$plusargs("B11=%d", B11)) begin
        $display("ERROR: Matrix inputs missing");
        $finish;
    end

    $dumpfile("systolic_wave.vcd");
    $dumpvars(0, tb_systolic);

    reset = 1;
    enable = 0;

    a_row0 = 0;
    a_row1 = 0;
    b_col0 = 0;
    b_col1 = 0;

    repeat (2) @(negedge clk);

    reset = 0;
    enable = 1;

    // Cycle 1
    @(negedge clk);
    a_row0 = A00;
    b_col0 = B00;
    a_row1 = 0;
    b_col1 = 0;

    // Cycle 2
    @(negedge clk);
    a_row0 = A01;
    b_col0 = B10;
    a_row1 = A10;
    b_col1 = B01;

    // Cycle 3
    @(negedge clk);
    a_row0 = 0;
    b_col0 = 0;
    a_row1 = A11;
    b_col1 = B11;

    // Cycle 4: drain the pipeline
    @(negedge clk);
    a_row0 = 0;
    a_row1 = 0;
    b_col0 = 0;
    b_col1 = 0;

    @(posedge clk);
    #1;

    $display("RESULTS_START");
    $display("C00=%0d", c00);
    $display("C01=%0d", c01);
    $display("C10=%0d", c10);
    $display("C11=%0d", c11);
    $display("RESULTS_END");

    $finish;
end

endmodule