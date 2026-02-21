module comp2sign #(parameter bits = 8)
(
    input mode,
    input [bits - 1 : 0]in2,
    output [bits - 1: 0]out2,
    output co
);

assign {co, out2} = mode ?(~{1'b0,in2} + 1'b1): {1'b0,in2};

endmodule