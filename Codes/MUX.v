module mux#( parameter bits = 6)
(
    input sel,
    input [bits -1 : 0]in1,
    input [bits - 1: 0]in2,
    output [bits -1 : 0] out
);

assign out = sel ? in1 : in2;

endmodule