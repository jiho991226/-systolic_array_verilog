`timescale 1ns/1ps
module systolic_1d (
    input                   clk, reset,
    input                   enable,
    input signed      [7:0] a,
    input signed      [7:0] b0, b1, b2, b3, b4 ,b5, b6, b7, b8, b9,
    output reg signed [31:0] c0, c1, c2, c3, c4, c5 ,c6, c7, c8, c9
);

always @(posedge clk or negedge reset) begin
    if(!reset) begin
        c0 <= 0; c1 <= 0; c2 <= 0; c3 <= 0; c4 <= 0; c5 <= 0; c6 <= 0; c7 <= 0; c8 <= 0; c9 <= 0;
    end else if (enable) begin
        c0 <= c0 + (a * b0);
        c1 <= c1 + (a * b1);
        c2 <= c2 + (a * b2);
        c3 <= c3 + (a * b3);
        c4 <= c4 + (a * b4);
        c5 <= c5 + (a * b5);
        c6 <= c6 + (a * b6);
        c7 <= c7 + (a * b7);
        c8 <= c8 + (a * b8);
        c9 <= c9 + (a * b9);    
    end
end
endmodule
