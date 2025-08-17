`timescale 1ns/1ps

module assign6_tb();
	
	reg clk;
	wire outclk;
	reg reset;
	
	parameter clk_period = 10;

	
	modifiy_clock mc(
							.inclk(clk),
							.outclk(outclk)
	);
	
	
	
	wire dir;
	wire [7:0] LED;
	wire [9:0] LEDG;
	
	assign dir = 1;
	assign LEDG[9:8] = 2'b0;
	dir_decision dd(
							.reset(reset),
							.clk(outclk),
							.dir(dir),
							.LED(LEDG[7:0])
	);
	
	/*
	initial begin
		dir = 1;  #(clk_period * 9);
		dir = 0;  #(clk_period * 9);
		reset = 1;
	end
	*/
	
	//assign LEDG[7:0] = LED[7:0];
	/*				
	assign6 a(
				.SW(10'b0),
				.CLOCK_50(clk),
				.LEDG(LEDG)
	);
	*/
	
	//LEDG = {2'b00, LED};
	
	
	
	
	
	
	initial
	begin
		reset = 1; #13
		reset = 0;
	end
	
	always
	begin
		clk = 1;
		forever #(clk_period / 2) clk = ~clk;
	end
	
	
	
	

endmodule