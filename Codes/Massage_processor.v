module Massage_processor(
    input clk,
    input rst,
    input [4:0] msg,
    input send,
    output out_msg
);

wire co2,co_10,en_cnt_10,shen;


Counter4bit counter_4bit(
    .clk(clk),
    .rst(rst),
    .en_cnt(co_10),
    .co_cnt(co2),
    .ldcnt(ldcnt)
);

counter #(10) counter_10bit(
    .clk(clk),
    .rst(rst),
    .en_cnt(en_cnt_10),
    .out_cnt(),
    .co(co_10)
);

shiftreg shiftreg (
    .clk(clk),
    .rst(rst),
    .data_in({msg,4'b0101}),
    .ldreg(ldreg),
    .shen(shen),
    .serout(out_msg)
);

Massage_processor_controller Massage_processor_controller (
    .clk(clk),
    .rst(rst),
    .send(send),
    .co2(co2),
    .co_10(co_10),
    .shen(shen),
    .ldcnt(ldcnt),
    .ldreg(ldreg),
    .en_cnt_10(en_cnt_10)
);


endmodule