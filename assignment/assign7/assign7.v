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

module assign7 (
						input [9:0]SW,
						input CLOCK_50,
						input [2:0] BUTTON,
						output [6:0] HEX3_D, 
						output [6:0] HEX2_D, 
						output [6:0] HEX1_D,
						output [6:0] HEX0_D,
						output [9:0] LEDG
);

	wire reset, timeclk, clk, timesw, alarmsw;
	wire minbtn, secbtn, msecbtn;
	wire [15:0] time_result;
	wire [15:0] alarm_result;
	wire set, alarm;
	wire [3:0] min, sec1, sec2, msec;
	
	assign reset = SW[0];
	assign timesw = SW[9];
	assign alarmsw = SW[8];
	assign clk = CLOCK_50;
	
	modifiy_clock mc(
							.reset(reset),
							.inclk(clk),
							.msecbtn(msecbtn)
	);
	
	one_pulse op1(
						.reset(reset),
						.clk(clk),
						.IN(BUTTON[2]),
						.OUT(minbtn)
	);
	
	one_pulse op2(
						.reset(reset),
						.clk(clk),
						.IN(BUTTON[1]),
						.OUT(secbtn)
	);
	
	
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
	
	
	display_logic dlmin(
							.in(min),
							.out(HEX3_D)
	);
	display_logic dlsec1(
							.in(sec1),
							.out(HEX2_D)
	);
	display_logic dlsec2(
							.in(sec2),
							.out(HEX1_D)
	);
	display_logic dlmsec(
							.in(msec),
							.out(HEX0_D)
	);

endmodule

//one_pulse
module one_pulse(
	input reset,
			clk,
			IN,
	output OUT
);
	parameter s0 = 2'b00,
				 s1 = 2'b01,
				 s2 = 2'b10;
	
	reg [1:0] CS;
	
	assign OUT = CS[1] & ~CS[0];
	
	always @(posedge clk)
	begin
		if(reset) CS <= s0;
		else begin
			case(CS)
				s0: if(IN == 1'b0) CS = s0;
					 else CS = s1;
				s1: if(IN == 1'b0) CS = s2;
					 else CS = s1;
				s2: CS = s0;
				default: CS = s0;
			endcase
		end
	end

endmodule

module modifiy_clock(
							input reset, inclk,
							output reg msecbtn
);
	parameter limit = 22'b11_1111_1111_1111_1111_1111;
	//parameter limit = 4'b1111;
	reg [21:0] count;
	
	
	always @(posedge inclk)
	begin
		if(reset) begin
			count <= 22'b0;
			msecbtn <= 1'b0;
		end
		else begin
			if(count == limit) begin
				msecbtn <= 1'b1;
				count <= 22'b0;
			end
			else begin
				msecbtn <= 1'b0;
				count <= count + 22'b1;
			end
		end
	end
endmodule

module select_display(
							input reset, clk, timesw, alarmsw, minbtn, sec2btn, msecbtn,
							output reg [15:0] result,
							output reg [9:0] LEDG
);

	wire [15:0] time_result, alarm_result, current_result;
	wire [9:0] tmpLEDG;
	wire set, alarm;
	reg current_clk;
	
	set_time st(
				.reset(reset),
				.clk(clk),
				.timesw(timesw),
				.minbtn(minbtn),
				.sec2btn(sec2btn),
				.result(time_result),
				.set(set)
	);
	
	set_alarm sa(
				.reset(reset),
				.clk(clk),
				.alarmsw(alarmsw),
				.minbtn(minbtn),
				.sec2btn(sec2btn),
				.result(alarm_result),
				.alarm(alarm)
	);
	
	current_time ct(
						.reset(reset),
						.clk(current_clk),
						.msecbtn(msecbtn),
						.set(set),
						.alarm(alarm),
						.time_result(time_result),
						.alarm_result(alarm_result),
						.result(current_result),
						.LEDG(tmpLEDG)
	);
	
	always @(*)
	begin
		if(reset) begin
			result <= 16'b0;
			LEDG <= 10'b0;
			current_clk <= 1'b0;
		end
		if(timesw) begin 
			current_clk <= 1'b0;
			result <= time_result;
			LEDG <= tmpLEDG;
		end
		else if(alarmsw) begin
			current_clk <= 1'b0;
			result <= alarm_result;
			LEDG <= tmpLEDG;
		end
		else begin
			current_clk <= clk;
			result <= current_result;
			LEDG <= tmpLEDG;
		end
	end
	
endmodule

module set_time (
						input reset, clk, timesw, minbtn, sec2btn,
						output reg [15:0] result,
						output reg set);
		
		reg sec1btn;
		reg [3:0] min, sec1, sec2;
		wire [3:0] msec;
		
		//status
		parameter s0 = 2'b00, s1 = 2'b01, s2 = 2'b10;
		
		reg [1:0] CS;
		
		assign msec = `ZERO;
		
		always @(posedge clk)
		begin
			result = {min, sec1, sec2, msec};
		end
		
		
		always @(posedge clk)
		begin
			if(reset) begin 
				CS <= s0;
			end
			else begin
				case(CS)
					s0: begin
						if(timesw) CS <= s1;
						else CS <= s0;
					end
					s1: begin
						if(timesw) CS <= s1;
						else CS <= s2;
					end
					s2: CS <= s0;
					//s3: CS <= s0;
					default : CS <= s0;
				endcase
			end
		end
		
		
		//output 출력
		always @(*)
		begin
			if(reset) begin
				set <= 1'b0;
			end
			else begin
				case(CS)
					s0: set <= 1'b0;
					s1: set <= 1'b0;
					s2: set <= 1'b1;
				endcase
			end
		end
		
		//sec2
		always @(posedge clk)
		begin
			if(reset | !timesw) begin
				 sec2= `ZERO;
			end
			else begin
				if(sec2btn)
				begin
					case(sec2)
						`ZERO: begin sec2 = `ONE; sec1btn = 1'b0; end
						`ONE: begin sec2 = `TWO; sec1btn = 1'b0; end
						`TWO: begin sec2 = `THREE; sec1btn = 1'b0; end
						`THREE: begin sec2 = `FOUR; sec1btn = 1'b0; end
						`FOUR: begin sec2 = `FIVE; sec1btn = 1'b0; end
						`FIVE: begin sec2 = `SIX; sec1btn = 1'b0; end
						`SIX: begin sec2 = `SEVEN; sec1btn = 1'b0; end
						`SEVEN: begin sec2 = `EIGHT; sec1btn = 1'b0; end
						`EIGHT: begin sec2 = `NINE; sec1btn = 1'b0; end
						`NINE: begin sec2 = `ZERO; sec1btn = 1'b1; end
					endcase
				end
				else sec1btn = 1'b0;
			end
		end
		
		//sec1
		always @(posedge clk)
		begin
			if(reset | !timesw) begin
				 sec1 = `ZERO;
			end
			else begin
				if(sec1btn)
				begin
					case(sec1)
						`ZERO: sec1 = `ONE;
						`ONE: sec1 = `TWO;
						`TWO: sec1 = `THREE;
						`THREE: sec1 = `FOUR;
						`FOUR: sec1 = `FIVE;
						`FIVE: sec1 = `SIX;
						`SIX: sec1 = `SEVEN;
						`SEVEN: sec1 = `EIGHT;
						`EIGHT: sec1 = `NINE;
						`NINE: sec1 = `ZERO;
					endcase
				end
			end
		end
		
		//min
		always @(posedge clk)
		begin
			if(reset | !timesw) begin
				 min = `ZERO;
			end
			else begin
				if(minbtn)
				begin
					case(min)
						`ZERO: min = `ONE;
						`ONE: min = `TWO;
						`TWO: min = `THREE;
						`THREE: min = `FOUR;
						`FOUR: min = `FIVE;
						`FIVE: min = `SIX;
						`SIX: min = `SEVEN;
						`SEVEN: min = `EIGHT;
						`EIGHT: min = `NINE;
						`NINE: min = `ZERO;
					endcase
				end
			end
		end

endmodule


module set_alarm (
						input reset, clk, alarmsw, minbtn, sec2btn,
						output reg [15:0] result,
						output reg alarm);

		reg sec1btn;
		reg [3:0] min, sec1, sec2;
		wire [3:0] msec;
		
		assign msec = `ZERO;
		
		reg [1:0] CS;
		parameter s0 = 2'b00, s1 = 2'b01, s2 = 2'b10;
		
		
		always @(posedge clk)
		begin
			result = {min, sec1, sec2, msec};
		end
		
		always @(posedge clk)
		begin
			if(reset) begin 
				CS <= s0;
			end
			else begin
				case(CS)
					s0: begin
						if(alarmsw) CS <= s1;
						else CS <= s0;
					end
					s1: begin
						if(alarmsw) CS <= s1;
						else CS <= s2;
					end
					s2: CS <= s0;
					default : CS <= s0;
				endcase
			end
		end
		
		
		//CS마다 result, alarm 어떻게 할것인지 output 진리표 만들기
		always @(*)
		begin
			if(reset) begin
				alarm = 1'b0;
			end
			else begin
				case(CS)
					s0: alarm = 1'b0;
					s1: alarm = 1'b0;
					s2: alarm = 1'b1;
				endcase
			end
		end
		
		
		//sec2
		always @(posedge clk)
		begin
			if(reset | !alarmsw) begin
				 sec2 = `ZERO;
			end
			else begin
				if(sec2btn)
				begin
					case(sec2)
						`ZERO: begin sec2 = `ONE; sec1btn = 1'b0; end
						`ONE: begin sec2 = `TWO; sec1btn = 1'b0; end
						`TWO: begin sec2 = `THREE; sec1btn = 1'b0; end
						`THREE: begin sec2 = `FOUR; sec1btn = 1'b0; end
						`FOUR: begin sec2 = `FIVE; sec1btn = 1'b0; end
						`FIVE: begin sec2 = `SIX; sec1btn = 1'b0; end
						`SIX: begin sec2 = `SEVEN; sec1btn = 1'b0; end
						`SEVEN: begin sec2 = `EIGHT; sec1btn = 1'b0; end
						`EIGHT: begin sec2 = `NINE; sec1btn = 1'b0; end
						`NINE: begin sec2 = `ZERO; sec1btn = 1'b1; end
					endcase
				end
				else sec1btn = 1'b0;
			end
		end
		
		//sec1
		always @(posedge clk)
		begin
			if(reset | !alarmsw) begin
				 sec1 = `ZERO;
			end
			else begin
				if(sec1btn) begin
					case(sec1)
						`ZERO: sec1 = `ONE;
						`ONE: sec1 = `TWO;
						`TWO: sec1 = `THREE;
						`THREE: sec1 = `FOUR;
						`FOUR: sec1 = `FIVE;
						`FIVE: sec1 = `SIX;
						`SIX: sec1 = `SEVEN;
						`SEVEN: sec1 = `EIGHT;
						`EIGHT: sec1 = `NINE;
						`NINE: sec1 = `ZERO;
					endcase
				end
			end
		end
		
		//min
		always @(posedge clk)
		begin
			if(reset | !alarmsw) begin
				 min= `ZERO;
			end
			else begin
				if(minbtn) begin
					case(min)
						`ZERO: min = `ONE;
						`ONE: min = `TWO;
						`TWO: min = `THREE;
						`THREE: min = `FOUR;
						`FOUR: min = `FIVE;
						`FIVE: min = `SIX;
						`SIX: min = `SEVEN;
						`SEVEN: min = `EIGHT;
						`EIGHT: min = `NINE;
						`NINE: min = `ZERO;
					endcase
				end
			end
		end
		
endmodule


module current_time(
							input reset, clk, msecbtn, set, alarm,
							input [15:0] time_result, alarm_result,
							output [15:0] result,
							output reg [9:0] LEDG
);
	reg [3:0] min, sec1, sec2, msec;
	wire [3:0] nmin, nsec1, nsec2, nmsec;
	reg [15:0] alarm_time;
	
	
	next_time nt(
						.reset(reset),
						.msecbtn(msecbtn),
						.clk(clk),
						.set(set),
						.now({min, sec1, sec2, msec}),
						.nxt({nmin, nsec1, nsec2, nmsec})
	);
	
	assign result = {min, sec1, sec2, msec};
	
	//set_time
	always @(*)
	begin
		if(reset) begin
			//{nmin, nsec1, nsec2, nmsec} <= 16'b0;
			{min, sec1, sec2, msec} <= 16'b0;
		end
		else if(set) begin
			{min, sec1, sec2, msec} <= time_result;
		end
		else begin
			{min, sec1, sec2, msec} <= {nmin, nsec1, nsec2, nmsec};
		end
		
	end
	
	always @(posedge clk)
	begin
		if(reset) alarm_time = 16'b0;
		if(alarm) begin
			alarm_time = alarm_result;
		end
	end
	
	//set_alarm
	always @(*)
	begin
		if(!alarm & !reset & ({min, sec1, sec2, msec} == alarm_time)) LEDG = 10'b11_1111_1111;
		else LEDG = 10'b0;
	end

endmodule

module next_time(
						input reset,
						input msecbtn,
						input set,
						input clk,
						input [15:0] now,
						output [15:0] nxt
						);
	
	reg [3:0] min, sec1, sec2, msec;
	reg sec1btn, sec2btn, minbtn;
	
	
	assign nxt = {min, sec1, sec2, msec};
	
	//msec
	always @(posedge clk)
	begin
		if(reset) begin 
			msec = `ZERO;
			sec2btn = 1'b0;
		end
		else if(set) begin
			msec = now[3:0];
			sec2btn = 1'b0;
		end
		else if(msecbtn) begin
			case(msec)
				`ZERO: begin msec = `ONE; sec2btn = 1'b0; end
				`ONE: begin msec = `TWO; sec2btn = 1'b0; end
				`TWO: begin msec = `THREE; sec2btn = 1'b0; end
				`THREE: begin msec = `FOUR; sec2btn = 1'b0; end
				`FOUR: begin msec = `FIVE; sec2btn = 1'b0; end
				`FIVE: begin msec = `SIX; sec2btn = 1'b0; end
				`SIX: begin msec = `SEVEN; sec2btn = 1'b0; end
				`SEVEN: begin msec = `EIGHT; sec2btn = 1'b0; end
				`EIGHT: begin msec = `NINE; sec2btn = 1'b0; end
				`NINE: begin msec = `ZERO; sec2btn = 1'b1; end
			endcase
		end
		else sec2btn = 1'b0;
	end
	
	//sec2
	always @(posedge clk)
	begin
		if(reset) begin
			sec2 = `ZERO;
			sec1btn = 1'b0;
		end
		else if(set) begin
			sec2 = now[7:4];
			sec1btn = 1'b0;
		end
		else if(sec2btn) begin
			case(sec2)
				`ZERO: begin sec2 = `ONE; sec1btn = 1'b0; end
				`ONE: begin sec2 = `TWO; sec1btn = 1'b0; end
				`TWO: begin sec2 = `THREE; sec1btn = 1'b0; end
				`THREE: begin sec2 = `FOUR; sec1btn = 1'b0; end
				`FOUR: begin sec2 = `FIVE; sec1btn = 1'b0; end
				`FIVE: begin sec2 = `SIX; sec1btn = 1'b0; end
				`SIX: begin sec2 = `SEVEN; sec1btn = 1'b0; end
				`SEVEN: begin sec2 = `EIGHT; sec1btn = 1'b0; end
				`EIGHT: begin sec2 = `NINE; sec1btn = 1'b0; end
				`NINE: begin sec2 = `ZERO; sec1btn = 1'b1; end
			endcase
		end
		else sec1btn = 1'b0;
	end
	
	//sec1
	always @(posedge clk)
	begin
		if(reset) begin
			sec1 = `ZERO;
			minbtn = 1'b0;
		end
		else if(set) begin
			sec1 = now[11:8];
			minbtn = 1'b0;
		end
		else if(sec1btn) begin
			case(sec1)
				`ZERO: begin sec1 = `ONE; minbtn = 1'b0; end
				`ONE: begin sec1 = `TWO; minbtn = 1'b0; end
				`TWO: begin sec1 = `THREE; minbtn = 1'b0; end
				`THREE: begin sec1 = `FOUR; minbtn = 1'b0; end
				`FOUR: begin sec1 = `FIVE; minbtn = 1'b0; end
				`FIVE: begin sec1 = `SIX; minbtn = 1'b0; end
				`SIX: begin sec1 = `SEVEN; minbtn = 1'b0; end
				`SEVEN: begin sec1 = `EIGHT; minbtn = 1'b0; end
				`EIGHT: begin sec1 = `NINE; minbtn = 1'b0; end
				`NINE: begin sec1 = `ZERO; minbtn = 1'b1; end
			endcase
		end
		else minbtn = 1'b0;
	end
	
	//min
	always @(posedge clk)
	begin
		if(reset) begin
			min = `ZERO;
		end
		else if(set) begin
			min = now[15:12];
		end
		else if(minbtn) begin
			case(min)
				`ZERO: min = `ONE; 
				`ONE: min = `TWO;
				`TWO: min = `THREE;
				`THREE: min = `FOUR;
				`FOUR: min = `FIVE;
				`FIVE: min = `SIX;
				`SIX: min = `SEVEN;
				`SEVEN: min = `EIGHT;
				`EIGHT: min = `NINE;
				`NINE: min = `ZERO;
			endcase
		end
	end

endmodule

module display_logic(
	input [3:0] in,
	output [6:0] out
);

	//reg
	reg [6:0] OUTPUT_TEMP;
	
	assign out = ~OUTPUT_TEMP;
	
	always @ (*)
	begin
		case(in)
			4'b0000: OUTPUT_TEMP = 7'b011_1111;
			4'b0001: OUTPUT_TEMP = 7'b000_0110;
			4'b0010: OUTPUT_TEMP = 7'b101_1011;
			4'b0011: OUTPUT_TEMP = 7'b100_1111;
			4'b0100: OUTPUT_TEMP = 7'b110_0110;
			4'b0101: OUTPUT_TEMP = 7'b110_1101;
			4'b0110: OUTPUT_TEMP = 7'b111_1101;
			4'b0111: OUTPUT_TEMP = 7'b000_0111;
			4'b1000: OUTPUT_TEMP = 7'b111_1111;
			4'b1001: OUTPUT_TEMP = 7'b110_0111;
			default : OUTPUT_TEMP = 7'b000_0000;
		endcase
	end
	

endmodule