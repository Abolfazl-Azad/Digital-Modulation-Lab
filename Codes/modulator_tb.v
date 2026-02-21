module modulator_tb();


reg rst,send;
reg [4:0] msg;
reg mode;
reg init;
wire [7:0]out_modulator;
reg clk = 0;
always #10 clk = ~clk ;

modulator cut(
    .clk(clk),
    .rst(rst),
    .msg(msg),
    .send(send),
    .mode(mode),
    .init(init),
    .out_modulator(out_modulator)
);

initial begin
    mode = 1'b0;

    rst = 1'b1;
    #20 ;
    init = 1'b0;
    rst = 1'b0;
    #20;
    init = 1'b1;

    msg = 5'b01101;

    @(posedge clk);
    send = 1'b1;



    #1000000
    // mode = 1'b0;
    // init = 1'b0;
    // rst = 1'b1;
    // #20 ;
    // rst = 1'b0;
    // init = 1'b1;

    // msg = 5'b01101;

    // @(posedge clk);
    // send = 1'b1;
    // @(posedge clk);
    // send = 1'b0;
    

$stop;
    
end


endmodule