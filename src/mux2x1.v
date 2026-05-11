module mux2x1(
	input wire [15:0] a,
	input wire [15:0] b,
	input wire sel,
	output wire [15:0] out
);		 

assign out = (sel == 1'b0) ? a : b;	   
			 
endmodule				 


