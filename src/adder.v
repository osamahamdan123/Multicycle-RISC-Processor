module adder(
	input wire [15:0] in1,
	input wire [15:0] in2,
	output reg [15:0] out
);	   

reg [15:0] temp;

always @* begin	 					
	temp = {in1[15],in1[13:0],1'b0};
	out = temp + in2;
end
endmodule			


