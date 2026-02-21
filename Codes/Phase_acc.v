`define STATE1 2'b00
`define STATE2 2'b01
`define STATE3 2'b10
`define STATE4 2'b11

module phase_acc(
    input clk,
    input rst,

    output [5:0]out_cnt,
    output reg sign,
    output reg phase_pos
);


reg [1:0] n_state,P_state;

wire co;

always @(posedge clk, posedge rst) begin
    if(rst)
        P_state <= `STATE1;
    else
        P_state <= n_state; 
end

always @(*) begin
    case (P_state) 
        `STATE1:  if(co) begin n_state = `STATE2; end else begin n_state = `STATE1; end 
        `STATE2:  if(co) begin n_state = `STATE3; end else begin n_state = `STATE2; end 
        `STATE3:  if(co) begin n_state = `STATE4; end else begin n_state = `STATE3; end 
        `STATE4:  if(co) begin n_state = `STATE1; end else begin n_state = `STATE4; end 
        default: ;
    endcase
    
end

always@(*)begin
    {sign,phase_pos} <= 0;
    case (P_state)
        `STATE1: begin sign <= 1'b0; phase_pos <= 1'b0; end
        `STATE2: begin sign <= 1'b0; phase_pos <= 1'b1; end
        `STATE3: begin sign <= 1'b1; phase_pos <= 1'b0; end
        `STATE4: begin sign <= 1'b1; phase_pos <= 1'b1; end
        default: ;
    endcase
    
end

counter #(6) counter6bit (
    .clk(clk),
    .rst(rst),
    .out_cnt(out_cnt),
    .co(co),
    .en_cnt(1'b1)
);

endmodule
