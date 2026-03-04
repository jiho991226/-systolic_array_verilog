`timescale 1ns/1ps
module systolic_2d (
    input                    clk, reset,
    input signed      [7:0]  a1, a2,
    input signed      [7:0]  b1, b2,
    output reg signed [31:0] c1, c2, c3, c4
);

reg signed [7:0] a_1_to_2;
reg signed [7:0] a_3_to_4;

reg signed [7:0] b_1_to_3;
reg signed [7:0] b_2_to_4;

always @(posedge clk or negedge reset) begin
    if(!reset) begin
        c1 <= 0; c2 <= 0; c3 <= 0; c4 <= 0;
        a_1_to_2 <= 0; a_3_to_4 <= 0;
        b_1_to_3 <= 0; b_2_to_4 <= 0;
    end else begin
    c1       <= c1 + (a1 * b1);
    a_1_to_2 <= a1;
    b_1_to_3 <= b1;

    c2       <= c2 + (a_1_to_2 * b2);
    b_2_to_4 <= b2;

    c3       <= c3 + (a2 * b_1_to_3);
    a_3_to_4 <= a2;

    c4       <= c4 + (a_3_to_4 * b_2_to_4);
    end
end
endmodule
