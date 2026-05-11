module I2J(
	input wire m,
	input wire [2:0] rdOld,
	input wire [2:0] rs1Old,
	input wire [4:0] immOld,   
	output reg [11:0] offset
);

always @* begin
	offset <= {m,rdOld,rs1Old,immOld};
end
endmodule			   

