`define IDLE 2'b00
`define SHIFT 2'b01

module Massage_processor_controller(
    input clk,
    input rst,
    input send,
    input co2,
    input co_10,
    output reg shen,
    output reg ldcnt,
    output reg ldreg,
    output reg en_cnt_10
);

reg [1:0] n_state , p_state;

always @(posedge clk, posedge rst) begin
    if(rst)
        p_state <= `IDLE;
    else 
        p_state <= n_state;
end

always @(*) begin
    case (p_state)
        `IDLE: if(send) begin n_state <= `SHIFT; end else begin n_state <= `IDLE; end
        `SHIFT: if(co2) begin n_state <= `IDLE; end else begin n_state <= `SHIFT; end 
        default: ;
    endcase
end

always @(*) begin
    {ldcnt, ldreg, shen,en_cnt_10} = 4'b0;
    case (p_state)
        `IDLE:begin ldcnt <= 1'b1;ldreg <= 1'b1; end
        `SHIFT: begin en_cnt_10 <= 1'b1; shen <= co_10; end
        default: ;
    endcase
    
end

endmodule