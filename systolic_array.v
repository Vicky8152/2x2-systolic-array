module systolic_array (
    input clk,
    input reset,
    input enable,

    input signed [7:0] a_row0,
    input signed [7:0] a_row1,

    input signed [7:0] b_col0,
    input signed [7:0] b_col1,

    output signed [23:0] c00,
    output signed [23:0] c01,
    output signed [23:0] c10,
    output signed [23:0] c11
);

// Connections between Processing Elements
wire signed [7:0] a00_right;
wire signed [7:0] b00_down;

wire signed [7:0] a10_right;
wire signed [7:0] b01_down;

// Unused output connections
wire signed [7:0] unused_a01;
wire signed [7:0] unused_b10;
wire signed [7:0] unused_a11;
wire signed [7:0] unused_b11;

// PE00
pe PE00 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_in(a_row0),
    .b_in(b_col0),
    .a_out(a00_right),
    .b_out(b00_down),
    .acc(c00)
);

// PE01
pe PE01 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_in(a00_right),
    .b_in(b_col1),
    .a_out(unused_a01),
    .b_out(b01_down),
    .acc(c01)
);

// PE10
pe PE10 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_in(a_row1),
    .b_in(b00_down),
    .a_out(a10_right),
    .b_out(unused_b10),
    .acc(c10)
);

// PE11
pe PE11 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a_in(a10_right),
    .b_in(b01_down),
    .a_out(unused_a11),
    .b_out(unused_b11),
    .acc(c11)
);

endmodule