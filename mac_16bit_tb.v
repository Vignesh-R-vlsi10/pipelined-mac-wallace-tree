`timescale 1ns / 1ps

module mac_16bit_tb;

reg clk;
reg reset;
reg [15:0] A;
reg [15:0] B;

wire [31:0] ACC;

mac_16bit uut (
.clk(clk),
.reset(reset),
.A(A),
.B(B),
.ACC(ACC)
);

always #5 clk = ~clk;

initial
begin
clk = 0;
reset = 1;
A = 0;
B = 0;

#10 reset = 0;

A = 16'd20; B = 16'd3;
#10;

A = 16'd15; B = 16'd4;
#10;

A = 16'd10; B = 16'd6;
#10;

#50 $stop;
end

endmodule