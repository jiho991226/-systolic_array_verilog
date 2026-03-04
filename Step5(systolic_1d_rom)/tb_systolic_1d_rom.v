`timescale 1ns/1ps
module tb_systolic_1d_rom;
reg                 clk, reset;
reg                 enable;
reg signed  [7:0]   a;
reg signed  [7:0]   b0, b1, b2, b3, b4, b5, b6 ,b7 ,b8 ,b9;
wire signed [31:0]  c0, c1, c2, c3, c4, c5, c6, c7, c8, c9;

reg         [3:0]   addr;
wire signed [7:0]   rom_data;

weight_rom u_rom (
    .clk(clk),
    .addr(addr),
    .data(rom_data)
);

systolic_1d u_dut(
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a(a),
    .b0(b0), .b1(b1), .b2(b2), .b3(b3), .b4(b4), .b5(b5), .b6(b6), .b7(b7), .b8(b8), .b9(b9),
    .c0(c0), .c1(c1), .c2(c2), .c3(c3), .c4(c4), .c5(c5), .c6(c6), .c7(c7), .c8(c8), .c9(c9)
);

always #5 clk = ~clk;

integer i;

initial begin
    clk = 0;
    reset = 0;
    a = 8'd10;
    enable = 0;
    addr = 0;

    @(posedge clk); #1;
    reset = 1;

    for(i = 0; i < 10; i = i +1) begin
    @(posedge clk); #1;
    addr = i;
    end

    @(posedge clk); #1;
    b0 = rom_data; addr = 0;
    @(posedge clk); #1;
    b1 = rom_data; addr = 1;
    @(posedge clk); #1;
    b2 = rom_data; addr = 2;
    @(posedge clk); #1;
    b3 = rom_data; addr = 3;
    @(posedge clk); #1;
    b4 = rom_data; addr = 4;
    @(posedge clk); #1;
    b5 = rom_data; addr = 5;
    @(posedge clk); #1;
    b6 = rom_data; addr = 6;
    @(posedge clk); #1;
    b7 = rom_data; addr = 7;
    @(posedge clk); #1;
    b8 = rom_data; addr = 8;
    @(posedge clk); #1;
    b9 = rom_data; addr = 9;

    @(posedge clk); #1;
    enable = 1;

    #100;

    @(posedge clk); #1;
    a = 0;
    enable = 0;

    #50;
    $finish;
end
endmodule
