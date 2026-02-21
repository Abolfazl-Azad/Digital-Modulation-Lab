module PWM(
    input clk,
    input rst,
    input [7:0]t,
    output pwm
);

wire [7:0]out_cnt;
counter #(8) counter8bit(
    .clk(clk),
    .rst(rst),
    .en_cnt(1'b1),
    .out_cnt(out_cnt),
    .co()
);

assign pwm = (out_cnt > t) ? 1'b0:1'b1;

endmodule