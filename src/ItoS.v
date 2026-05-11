module I2S(
	input wire m,
	input wire [2:0] rdOld,
	input wire [2:0] rs1Old,
	input wire [4:0] immOld,
	output reg [2:0] rs1,
	output reg [7:0] imm
);

always @* begin
	rs1 <= {m,rdOld[2:1]};
	imm <= {rdOld[0],rs1Old,immOld[4:1]};
end
endmodule	   


