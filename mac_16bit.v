module mac_16bit(
input clk,
input reset,
input [15:0] A,
input [15:0] B,
output reg [31:0] ACC
);

wire [31:0] mult;

assign mult = A * B;

always @(posedge clk or posedge reset)
begin
    if(reset)
        ACC <= 0;
    else
        ACC <= ACC + mult;
end

endmodule