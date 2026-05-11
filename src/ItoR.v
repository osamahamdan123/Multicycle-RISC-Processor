module I2R(
	input wire m,
	input wire [2:0] rdOld,
	input wire [2:0] rs1Old,
	input wire [4:0] immOld,
	output reg [2:0] rd,
	output reg [2:0] rs1,
	output reg [2:0] rs2
);

always @* begin
	rd <= {m,rdOld[2:1]};
	rs1 <= {rdOld[0],rs1Old[2:1]};
	rs2 <= {rs1Old[0],immOld[4:3]};
end
endmodule			   

