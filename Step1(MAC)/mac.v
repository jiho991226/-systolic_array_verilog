`timescale 1ns / 1ps
module mac (
    input signed      [7:0]   a, b,
    input                     clk, reset,
    output reg signed [31:0]  c
);

always @(posedge clk or negedge reset) begin
    if (!reset) begin
    c <= 32'b0;
    end else begin
    c <= c + (a * b);
    end
end
endmodule

