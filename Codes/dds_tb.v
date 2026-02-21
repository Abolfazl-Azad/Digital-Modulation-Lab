`timescale 1ns/1ns

module dds_tb();


reg rst;
wire msb;
wire [7:0]out_dds;
reg clk = 0;
always #1 clk = ~clk ;

    DDS dds(
        .clk(clk),
        .rst(rst),
        .out_DDS(out_dds),
        .msb(msb)
);

initial begin
    rst = 1'b1;
    repeat(5) @(posedge clk)
    rst = 1'b0;

    #1000;
    $stop;
end


endmodule