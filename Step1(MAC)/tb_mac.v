`timescale 1ns / 1ps

module tb_mac;
reg                clk, reset;
reg signed  [7:0]  a, b;
wire signed [31:0] c;

always #5 clk = ~clk;

mac u_mac (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .c(c)
);

initial begin
        clk = 0; reset = 0; a = 0; b = 0;
#20     reset = 1;
#10     a = 2; b = 3;
#50
$finish;
end

endmodule
