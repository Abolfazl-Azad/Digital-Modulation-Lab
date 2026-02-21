module modulator_with_pwm(
    input clk,
    input rst,
    input send,
    input mode,
    input [4:0]msg,
    input init,
    output pwm
);

wire [7:0]out_modulator;
modulator modulator(
    .clk(clk),
    .rst(rst),
    .msg(msg),
    .send(send),
    .mode(mode),
    .init(init),
    .out_modulator(out_modulator)
);

PWM pwm1(
    .clk(clk),
    .rst(rst),
    .t(out_modulator),
    .pwm(pwm)
);

endmodule