module comp2s #(parameter bits = 6)
(
    input [bits - 1 : 0]in2,
    output [bits - 1: 0]out2
);

assign out2 = (~in2 + 1'b1);

endmodule