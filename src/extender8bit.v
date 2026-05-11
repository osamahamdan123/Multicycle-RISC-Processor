module extend8(
	input wire [7:0] in,
	output reg [15:0] out
);

always @* begin
		out[15:8] = 8'b0;
		out[7:0] = in[7:0];
end
endmodule		   


