module datamem(				  
	input wire clk,
	input wire [15:0] address,
	input wire [15:0] datain,
	input wire memread,
	input wire memwrite, 
	input wire wrByte,
	output reg [15:0] dataout
);			  

reg [7:0] mem[31:0];  

initial begin
	for (int i = 0; i < 32; i = i + 1) begin
		mem[i] = 8'd0;
	end
end

always @(posedge clk) begin
	if (memwrite) begin
		if (wrByte) begin
			mem[address] <= datain[7:0];
		end
		else begin
			mem[address] <= datain[7:0];
			mem[address + 1] <= datain[15:8];
		end
		
	end
end	   

always @* begin
	if (memread) begin
		dataout <= {mem[address + 1], mem[address]};
	end
end
endmodule			 
		 