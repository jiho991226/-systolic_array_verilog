`timescale 1ns/1ps
module weight_rom (
    input                   clk,
    input             [3:0] addr,
    output reg signed [7:0] data
);

reg signed [7:0] mem [0:9]; //mem[0] ~ mem[9]까지 존재

initial begin
    $readmemh("weight.hex", mem); //hex파일로 되어 있는 데이터를 차례대로 입력
end

always @(posedge clk) begin
    data <= mem[addr];
end
endmodule
