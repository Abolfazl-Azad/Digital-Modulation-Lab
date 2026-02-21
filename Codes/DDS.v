module DDS(
    input clk,
    input rst,

    output [7:0] out_DDS,
    output msb
);


wire sign,phase_pos;
wire [5:0]out_cnt;

phase_acc phase_acc (
    .clk(clk),
    .rst(rst),
    .sign(sign),
    .phase_pos(phase_pos),
    .out_cnt(out_cnt)
);

wire [5:0]out2s;

comp2s comp2s(
    .in2(out_cnt),
    .out2(out2s)
);

wire [5:0] address_sin;

mux #(6)mux (
    .in1(out2s),
    .in2(out_cnt),
    .sel(phase_pos),
    .out(address_sin)
);

wire [7:0] sin_value;

sin_rom sin_rom(
    .address(address_sin),
    .sin_value(sin_value)
);

wire [7:0] in_signcomp;


wire selmux2;
assign selmux2 = phase_pos & (~|out_cnt) ;

mux #(8) mux2(
    .in1(8'b11111111),
    .in2(sin_value),
    .sel(selmux2),
    .out(in_signcomp)
);

comp2sign comp2sign(
    .mode(sign),
    .in2(in_signcomp),
    .out2(out_DDS),
    .co(msb)
);

endmodule