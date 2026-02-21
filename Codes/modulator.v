module modulator(
    input clk,
    input rst,
    input send,
    input mode,
    input [4:0]msg,
    input init,
    output [7:0] out_modulator
);

wire clk_dds,co_H,co_L, out_msg;
wire [7:0]out_DDS;

freqdivide freqdivider_high (
    .clk(clk),
    .rst(rst),
    .init(~init),
    .SW(3'b0),
    .HL(1'b1),
    .co(co_H)
);

freqdivide freqdivider_low (
    .clk(clk),
    .rst(rst),
    .init(~init),
    .SW(3'b0),
    .HL(1'b0),
    .co(co_L)
);

Massage_processor Massage_processor (
    .clk(co_H),
    .rst(rst),
    .msg(msg),
    .send(send),
    .out_msg(out_msg)
);

mux #(1) muxbeforedds (
    .sel(out_msg),
    .in1(co_H),
    .in2(co_L),
    .out(clk_dds)
);

DDS DDS (
    .clk(clk_dds),
    .rst(rst),
    .out_DDS(out_DDS),
    .msb(msb)
);


assign sel2 = out_msg | mode;

mux #(8)mux2 (
    .sel(sel2),
    .in1(out_DDS),
    .in2(8'b0),
    .out(out_modulator)
);

endmodule