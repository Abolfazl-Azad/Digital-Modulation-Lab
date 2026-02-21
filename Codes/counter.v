module counter #(
    parameter bits = 6
) (
    input clk,
    input rst,
    input en_cnt,

    output reg [bits-1 : 0]out_cnt,
    output co
);


always @(posedge clk, posedge rst) begin
    if(rst)
        out_cnt <= 0;
    else if (en_cnt)
        out_cnt <= out_cnt + 1;
    else 
        out_cnt <= out_cnt;
end

assign co = &out_cnt;
    
endmodule