`timescale 1ns/1ps
module tb_systolic_2d;
reg                clk, reset;
reg signed  [7:0]  a1, a2;
reg signed  [7:0]  b1, b2;
wire signed [31:0] c1, c2, c3, c4;

systolic_2d u_dut (
    .clk(clk), .reset(reset),
    .a1(a1), .a2(a2),
    .b1(b1), .b2(b2),
    .c1(c1), .c2(c2), .c3(c3), .c4(c4)
);

always #5 clk = ~clk;

initial begin
    clk = 0; reset = 0;
    a1 = 0; a2 = 0;
    b1 = 0; b2 = 0;

    @(posedge clk); #1;
    reset = 1;

    b1 = 8'd2; b2 = 8'd3; 

    @(posedge clk); #1;
    a1 = 8'd20; a2 = 8'd10;
    
    @(posedge clk); #1;
    a1 = 8'd40; a2 = 8'd20;
    
    @(posedge clk); #1;
    a1 = 8'd80; a2 = 8'd40;
    
    #50;
    $finish;
end
endmodule
