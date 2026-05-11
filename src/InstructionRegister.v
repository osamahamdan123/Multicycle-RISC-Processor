module IR(
	input wire [15:0] instruction, 
	output reg [3:0] opcode,
	output reg m,
	output reg [2:0] rd,
	output reg [2:0] rs1,
	output reg [4:0] imm
);

always @* begin
	opcode <= instruction[15:12];
	m <= instruction[11];
	rd <= instruction[10:8];
	rs1 <= instruction[7:5];
	imm <= instruction[4:0];
end
endmodule			


