`timescale 1ns/1ps

module assign5_tb();
/*
	input [9:0] SW,
	input CLOCK_50,
	output [6:0] HEX3_D,
	output [6:0] HEX1_D,
	output [6:0] HEX0_D
	assign5 dut(
					.SW()
	);
	*/
	parameter clk_period = 10;
	
	reg reset, clk;
	
	/*one_pulse
	reg in;
	wire out;
	
	one_pulse op(
						.reset(reset),
						.clk(clk),
						.IN(in),
						.OUT(out)
	);
	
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
	
	/* dispense_coffee
	reg coffee;
	wire [3:0] HEX3;
	dispense_coffee dc(
							.reset(reset),
							.clk(clk),
							.coffee(coffee),
							.HEX3(HEX3)
	);
	
	
	initial
	begin
		coffee = 1'b0; #(clk_period * 2)
		coffee = 1'b1; #(clk_period * 2)
		coffee = 1'b0; #(clk_period * 2)
		coffee = 1'b1; #(clk_period * 2)
		coffee = 1'b0; #(clk_period * 2)
		//reset = 1; #(clk_period * 2)
		//reset = 0; #(clk_period * 2)
		coffee = 1'b1; #(clk_period * 2)
		coffee = 1'b0;
		//in = 1'b0; #(clk_period * 2)
		//in = 1'b1; #(clk_period * 2)
		//in = 1'b0;
	end
	*/
	
	
	reg coffee, change;
	reg [2:0] WON;
	wire [3:0] HEX1, HEX0;
	wire coffee_add;
	
	vending_logic vl(
							.reset(reset),
							.clk(clk),
							.coffee(coffee),
							.change(change),
							.WON(WON),
							.HEX1(HEX1),
							.HEX0(HEX0),
							.coffee_add(coffee_add)
	);
	
	initial
	begin
		coffee = 1'b0; change = 1'b0; WON = 3'b000; #(clk_period * 2)
		//coffee = 1'b0; change = 1'b0; WON = 3'b001; #(clk_period * 1)
		//coffee = 1'b0; change = 1'b0; WON = 3'b000; #(clk_period * 3)
		coffee = 1'b0; change = 1'b0; WON = 3'b010; #(clk_period * 1)
		coffee = 1'b0; change = 1'b0; WON = 3'b000; #(clk_period * 3)
		coffee = 1'b0; change = 1'b0; WON = 3'b100; #(clk_period * 1)
		coffee = 1'b0; change = 1'b0; WON = 3'b000; #(clk_period * 3)
		coffee = 1'b1; change = 1'b0; WON = 3'b000; #(clk_period * 1)
		coffee = 1'b0; change = 1'b0; WON = 3'b000; #(clk_period * 3)
		coffee = 1'b0; change = 1'b1; WON = 3'b000; #(clk_period * 1)
		coffee = 1'b0; change = 1'b0; WON = 3'b000;
		//coffee = 1'b1; change = 1'b0; WON = 3'b000; #(clk_period * 1)
		//coffee = 1'b0; change = 1'b1; WON = 3'b000;
		//reset = 1; #(clk_period * 1)
		//reset = 0;
	end
	
	
	/*
	reg [3:0] HEX3;
	wire [6:0] HEX1_D;
	
	display_logic hex1(
							.in(HEX3),
							.out(HEX1_D));
							
	
	initial
	begin
		HEX3 = 4'b0000; #(clk_period * 1)
		HEX3 = 4'b0001; #(clk_period * 1)
		HEX3 = 4'b0010; #(clk_period * 1)
		HEX3 = 4'b0011; #(clk_period * 1)
		HEX3 = 4'b0100; #(clk_period * 1)
		HEX3 = 4'b0101; #(clk_period * 1)
		reset = 1; #(clk_period * 1)
		reset = 0;
		//in = 1'b0; #(clk_period * 2)
		//in = 1'b1; #(clk_period * 2)
		//in = 1'b0;
	end
	*/
	
	
	
	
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