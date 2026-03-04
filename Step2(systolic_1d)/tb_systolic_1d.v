`timescale 1ns/1ps
module tb_systolic_1d;
reg                reset, clk;
reg signed  [7:0]  a;
reg signed  [7:0]  b0, b1, b2, b3, b4, b5, b6, b7, b8, b9;
wire signed [31:0] c0, c1, c2, c3, c4, c5, c6, c7, c8, c9;

systolic_1d u_dut(
    .clk(clk),
    .reset(reset),
    .a(a),
    .b0(b0), .b1(b1), .b2(b2), .b3(b3), .b4(b4), .b5(b5), .b6(b6), .b7(b7), .b8(b8), .b9(b9),
    .c0(c0), .c1(c1), .c2(c2), .c3(c3), .c4(c4), .c5(c5), .c6(c6), .c7(c7), .c8(c8), .c9(c9)
);

always #5 clk = ~clk;

integer i;

initial begin
clk = 0;
reset = 0;
a = 0;

b0 = 8'd1; b1 = 8'd2; b2 = 8'd3; b3 = 8'd4; b4 = 8'd5; b5 = 8'd6; b6 = 8'd7; b7 = 8'd8; b8 = 8'd9; b9 = 8'd10; // 가중치 설정

#10;
reset = 1;

for (i = 1; i <= 10; i = i + 1) begin
    a = i * 10;
    #10;
end

a = 8'd0;

#50;

$finish;
end
endmodule
