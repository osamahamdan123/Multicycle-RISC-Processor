module extend5(
	input wire [4:0] in,
	input wire sign,
	output reg [15:0] out
);

always @* begin
	if (sign) begin
		out[4:0] = in[4:0];
		out[15:5] = {11{in[4]}};
	end
	else begin
		out[15:5] = 11'b0;
		out[4:0] = in[4:0];
	end
end
endmodule	   


