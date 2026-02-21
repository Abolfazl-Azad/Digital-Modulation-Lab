module massage_pr_tb();


reg rst,send;
reg [4:0] msg;
wire out_msg;
reg clk = 0;
always #10 clk = ~clk ;

Massage_processor cut(
    .clk(clk),
    .rst(rst),
    .msg(msg),
    .send(send),
    .out_msg(out_msg)
);

initial begin
    rst = 1'b1;
    #20 ;
    rst = 1'b0;

    msg = 5'b01101;

    @(posedge clk);
    send = 1'b1;
    @(posedge clk);
    send = 1'b0;



    #1000000

$stop;
    
end


endmodule