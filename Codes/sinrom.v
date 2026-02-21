module sin_rom(
    input [5:0]address,
    output [7:0] sin_value
);

reg [7:0] sin_mem [63:0];

initial begin
    $readmemb("sine.mem", sin_mem);
end

assign sin_value = sin_mem[address];

endmodule