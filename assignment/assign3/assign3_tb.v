`timescale 1ns/1ps

module assign3_tb();

	reg clk;
	reg [9:0] SW;
	reg [2:0] BUTTON;
	wire [6:0] HEX1_D;
	reg tmp, reset;
	wire result;
	
	parameter clk_period = 10;
	
	/*
	assign3 dut(.CLOCK_50	(clk), 
					.SW			({9'b0, reset}),
					.BUTTON		(BUTTON), 
					.HEX1_D		(HEX1_D)
					);
	*/
	/*
	reg in;
	wire [2:0] rst;
	
	counter cnt(
					.in(in),
					.clk(clk),
					.reset(reset),
					.out(rst)
					);
	*/
	
	one_pulse_generator opg(
									.btn(BUTTON[0]),
									.clk(clk),
									.reset(reset),
									.out(result)
									);
	
	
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
	
	/*
	initial
	begin
		in = 1'b0; #(clk_period * 2)
		in = 1'b1; #(clk_period * 2)
		in = 1'b0; #(clk_period * 2)
		in = 1'b1; #(clk_period * 2)
		in = 1'b0; #(clk_period * 2)
		reset = 1; #(clk_period * 2)
		reset = 0;
		//in = 1'b0; #(clk_period * 2)
		//in = 1'b1; #(clk_period * 2)
		//in = 1'b0;
	end
	*/
	
	initial
	begin
		BUTTON = 3'b000; #(clk_period * 2)
		BUTTON = 3'b001; #(clk_period * 2)
		BUTTON = 3'b000; #(clk_period * 2)
		BUTTON = 3'b001; #(clk_period * 2)
		BUTTON = 3'b000; #(clk_period * 2)
		reset = 1; #(clk_period * 2)
		reset = 0;
	end
	
	/*
	one_pulse_generator opg(BUTTON[0], CLOCK_50, SW[0], tmp);
	always
	begin
		BUTTON = 3'b001; #100
		BUTTON = 3'b001; #100
		BUTTON = 3'b000; #100
		BUTTON = 3'b000; #100
		BUTTON = 3'b001; #100
		BUTTON = 3'b001; #100
		BUTTON = 3'b000;
	end
	*/
	
	
	
	
	
endmodule