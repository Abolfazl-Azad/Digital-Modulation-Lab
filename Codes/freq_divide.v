module freqdivide(
    input clk,
    input rst,
    input [2:0]SW,
    input init,
    input HL,
    output co
);

reg [4:0]fixed_value = 5'b0;
reg [8:0] out;

always @(posedge clk, posedge rst) begin

    if(rst) 
        out <= 0;
    else if(init | co)
        out <= {HL,SW,fixed_value};
    else 
        out <= out + 1;
end

assign co = &out;
endmodule