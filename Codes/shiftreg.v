module shiftreg(
    input clk,
    input rst,
    input shen,
    input ldreg,
    input [8:0] data_in,

    output serout
);

reg [8:0] data;

always @(posedge clk , posedge rst) begin
    if(rst)
        data <= 9'b0;
    else if(ldreg)
        data <= data_in;
    else if(shen)begin
        data <= data >> 1;
    end 
end

assign serout = data[0];


endmodule