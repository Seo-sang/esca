`timescale 1ns/1ps
`define ZERO 4'b0000
`define ONE 4'b0001
`define TWO 4'b0010
`define THREE 4'b0011
`define FOUR 4'b0100
`define FIVE 4'b0101
`define SIX 4'b0110
`define SEVEN 4'b0111
`define EIGHT 4'b1000
`define NINE 4'b1001

module assign7_tb();
	
	reg reset, clk, btn;
	reg timeclk, timesw, alarmsw;
	reg minbtn, secbtn;
	reg msecbtn;
	reg current_clk;
	wire [15:0] time_result, alarm_result, current_result, next_result;
	reg [15:0] time_result_in, current_result_in;
	//reg setin, alarmin;
	wire setout;
	wire [3:0] min, sec1, sec2, msec;
	//wire [3:0] nmin, nsec1, nsec2, nmsec;

	wire [6:0] HEX3, HEX2, HEX1, HEX0;
	wire [9:0] LEDG;
	
	parameter clk_period = 10;
	/*
	assign7 a(
					.SW({timesw, alarmsw, 7'b0, reset}),
					.CLOCK_50(clk),
					.BUTTON({minbtn, secbtn, 1'b0}),
					.HEX3_D(HEX3),
					.HEX2_D(HEX2),
					.HEX1_D(HEX1),
					.HEX0_D(HEX0),
					.LEDG(LEDG)
	);
	*/
	
	select_display sd(
							.reset(reset),
							.clk(clk),
							.timesw(timesw),
							.alarmsw(alarmsw),
							.minbtn(minbtn),
							.sec2btn(secbtn),
							.msecbtn(msecbtn),
							.result({min, sec1, sec2, msec}),
							.LEDG(LEDG)
	);
	
	/*
	set_time st(
				.reset(reset),
				.clk(clk),
				.timesw(timesw),
				.minbtn(minbtn),
				.sec2btn(secbtn),
				.result(time_result),
				.set(setout)
	);
	*/
	set_alarm sa(
				.reset(reset),
				.clk(clk),
				.alarmsw(alarmsw),
				.minbtn(minbtn),
				.sec2btn(secbtn),
				.result(alarm_result),
				.alarm(alarm)
	);
	
	current_time ct(
						.reset(reset),
						.clk(clk),
						.msecbtn(msecbtn),
						.set(setout),
						.alarm(alarm),
						.time_result(time_result),
						.alarm_result(alarm_result),
						.result(current_result),
						.LEDG(LEDG)
	);
	
	/*
	next_time nt(
						.reset(reset),
						.msecbtn(msecbtn),
						.clk(clk),
						.set(setout),
						.now(time_result),
						.nxt(next_result)
	);
	*/
	/*
	initial begin
		msecbtn = 1'b1; setin = 1'b0; current_result_in = 16'b0; #(clk_period * 5);
		msecbtn = 1'b1; setin = 1'b1; current_result_in = 16'b1111; #(clk_period * 1);
		msecbtn = 1'b1; setin = 1'b0; current_result_in = 16'b0; #(clk_period * 1);
		msecbtn = 1'b1; setin = 1'b0; current_result_in = 16'b0; #(clk_period * 1);
		msecbtn = 1'b1; setin = 1'b0; current_result_in = 16'b0; #(clk_period * 1);
	end*/
	
	initial begin
		timesw = 1'b0; alarmsw = 1'b0; minbtn = 1'b0; 
		secbtn = 1'b0; msecbtn = 1'b0; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b0; minbtn = 1'b0; 
		secbtn = 1'b0; msecbtn = 1'b1; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b1; minbtn = 1'b0; 
		secbtn = 1'b0; msecbtn = 1'b1; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b1; minbtn = 1'b0; 
		secbtn = 1'b1; msecbtn = 1'b1; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b1; minbtn = 1'b0; 
		secbtn = 1'b1; msecbtn = 1'b1; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b1; minbtn = 1'b0; 
		secbtn = 1'b1; msecbtn = 1'b1; //time_result_in = 16'b0;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b0; minbtn = 1'b0; 
		secbtn = 1'b0; msecbtn = 1'b1; //time_result_in = 16'b111111;
		#(clk_period * 3);
		
		timesw = 1'b0; alarmsw = 1'b0; minbtn = 1'b0; 
		secbtn = 1'b0; msecbtn = 1'b1; time_result_in = 16'b0;
		#(clk_period * 2);
	end
	
	
	/*
	modifiy_clock mc(
							.reset(reset),
							.inclk(clk),
							.msecbtn(msecbtn)
	);
	*/
	
	/*
	one_pulse op1(
						.reset(reset),
						.clk(clk),
						.IN(btn),
						.OUT(minbtn)
	);
	
	initial begin
		btn = 1; #(clk_period * 3)
		btn = 0;
	end
	
	*/
	/*
	set_time st(
					.reset(reset),
					.clk(clk),
					.timesw(timesw),
					.minbtn(minbtn), 
					.sec2btn(secbtn),
					.result(time_result),
					.set(set)
	);
	
	set_alarm sa(
					.reset(reset),
					.clk(clk),
					.alarmsw(alarmsw),
					.minbtn(minbtn), 
					.sec2btn(secbtn),
					.result(alarm_result),
					.alarm(alarm)
	);
	
	*/
	/*
	current_time ct(
							.reset(reset),
							.clk(clk),
							.timeclk(timeclk),
							.set(1'b0),
							.alarm(1'b0),
							.time_result(16'b0),
							.alarm_result(16'b0),
							.result({min, sec1, sec2, msec}),
							.LEDG(LEDG)
	);
	*/
	/*
	next_time nt(
						.reset(reset),
						.clk(clk),
						.msecbtn(msecbtn),
						.now({min, sec1, sec2, msec}),
						.nxt({nmin, nsec1, nsec2, nmsec})
	);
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
	
	/*
	initial
	begin
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `ZERO}; #(clk_period * 1)
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `ZERO}; #(clk_period * 1)
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `ZERO}; #(clk_period * 1)
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `ONE}; #(clk_period *  1)
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `ZERO}; #(clk_period * 1)
		{min, sec1, sec2, msec} <= {`ZERO,`ZERO, `ZERO, `TWO};
		
	end
	*/
	
endmodule 