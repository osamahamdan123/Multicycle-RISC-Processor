`timescale 1ps / 1ps

module tb_design2;


reg clk;

design2 uut (
    .clk(clk)
);

initial begin
    clk = 0;
end

always begin
    #5 clk = ~clk;
end


initial begin
    #10;

 

    // Finish the simulation
    #1500 $finish;
end

endmodule
