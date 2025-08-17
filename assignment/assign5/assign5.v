`define ONE 1'b1
`define ZERO 1'b0

module assign5(
	input [9:0] SW,
	input CLOCK_50,
	output [6:0] HEX3_D,
	output [6:0] HEX1_D,
	output [6:0] HEX0_D
);


	wire reset, clk, coffee, change;
	wire [2:0] won;
	wire [2:0] won_out;
	
	wire coffee_out, change_out, add;
	wire [3:0] HEX3, HEX1, HEX0;
	
	assign reset = SW[9];
	assign clk = CLOCK_50;
	assign coffee = SW[3];
	assign change = SW[4];
	assign won[2] = SW[2];
	assign won[1] = SW[1];
	assign won[0] = SW[0];
	
	
	//one_pulse input
	one_pulse op_won1(
						.reset(reset),
						.clk(clk),
						.IN(won[0]),
						.OUT(won_out[0])
	);
	one_pulse op_won5(
						.reset(reset),
						.clk(clk),
						.IN(won[1]),
						.OUT(won_out[1])
	);
	one_pulse op_won10(
						.reset(reset),
						.clk(clk),
						.IN(won[2]),
						.OUT(won_out[2])
	);
	one_pulse op_coffee(
						.reset(reset),
						.clk(clk),
						.IN(coffee),
						.OUT(coffee_out)
	);
	one_pulse op_change(
						.reset(reset),
						.clk(clk),
						.IN(change),
						.OUT(change_out)
	);
	
	//vending_logic
	vending_logic vl(
							.reset(reset),
							.clk(clk),
							.coffee(coffee_out),
							.change(change_out),
							.WON(won_out),
							.coffee_add(add), //output
							.HEX1(HEX1),
							.HEX0(HEX0)
	);
	
	//dispense_conffee
	dispense_coffee dc(
								.reset(reset),
								.clk(clk),
								.coffee(add),
								.HEX3(HEX3)
	);
	
	
	
	//display_logic
	display_logic hex3(
							.in(HEX3),
							.out(HEX3_D)
	);
	display_logic hex1(
							.in(HEX1),
							.out(HEX1_D)
	);
	display_logic hex0(
							.in(HEX0),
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
		else
			case(CS)
				s0: if(IN == `ZERO) CS = s0;
					 else CS = s1;
				s1: if(IN == `ZERO) CS = s2;
					 else CS = s1;
				s2: CS = s0;
				default: CS = s0;
			endcase
	end

endmodule

module dispense_coffee(
	input reset,
			clk,
			coffee,
	output [3:0] HEX3
);

	
	parameter s0 = 4'b0000,
				 s1 = 4'b0001,
				 s2 = 4'b0010,
				 s3 = 4'b0011,
				 s4 = 4'b0100,
				 s5 = 4'b0101,
				 s6 = 4'b0110,
				 s7 = 4'b0111,
				 s8 = 4'b1000,
				 s9 = 4'b1001;
				
	reg[3:0]	CS;
	
	assign HEX3 = CS;
	
	always @ (posedge clk)
	begin
		if(reset) CS <= s0;
		else
		begin
			case(CS)
				s0: if(coffee) CS = s1; else CS = s0;
				s1: if(coffee) CS = s2;  else CS = s1;
				s2: if(coffee) CS = s3; else CS = s2;
				s3: if(coffee) CS = s4; else CS = s3;
				s4: if(coffee) CS = s5; else CS = s4;
				s5: if(coffee) CS = s6; else CS = s5;
				s6: if(coffee) CS = s7; else CS = s6;
				s7: if(coffee) CS = s8; else CS = s7;
				s8: if(coffee) CS = s9; else CS = s8;
				default: CS = s9;
			endcase
		end
	end
	
endmodule

module vending_logic(
	input reset,
			clk,
			coffee,
			change,
	input [2:0] WON,
	output reg [3:0] HEX1,
	output reg [3:0] HEX0,
	output reg coffee_add
);

	parameter s0 =  32'b0000_0000_0000_0000,
				 s1 =  32'b0000_0000_0000_0001,
				 s2 =  32'b0000_0000_0000_0010,
				 s3 =  32'b0000_0000_0000_0011,
				 s4 =  32'b0000_0000_0000_0100,
				 s5 =  32'b0000_0000_0000_0101,
				 s6 =  32'b0000_0000_0000_0110,
				 s7 =  32'b0000_0000_0000_0111,
				 s8 =  32'b0000_0000_0000_1000,
				 s9 =  32'b0000_0000_0000_1001,
				 s10 = 32'b0000_0000_0000_1010,
				 s11 = 32'b0000_0000_0000_1011,
				 s12 = 32'b0000_0000_0000_1100,
				 s13 = 32'b0000_0000_0000_1101,
				 s14 = 32'b0000_0000_0000_1110,
				 s15 = 32'b0000_0000_0000_1111,
				 s16 = 32'b0000_0000_0001_0000,
				 s17 = 32'b0000_0000_0001_0001,
				 s18 = 32'b0000_0000_0001_0010,
				 s19 = 32'b0000_0000_0001_0011,
				 s20 = 32'b0000_0000_0001_0100;
				 
	parameter won0 = 3'b000,
				 won1 = 3'b001, 
				 won5 = 3'b010, 
				 won6 = 3'b011, 
				 won10 = 3'b100, 
				 won11 = 3'b101, 
				 won15 = 3'b110,
				 won16 = 3'b111;
				 
	parameter num0 = 4'b0000,
				 num1 = 4'b0001,
				 num2 = 4'b0010,
				 num3 = 4'b0011,
				 num4 = 4'b0100,
				 num5 = 4'b0101,
				 num6 = 4'b0110,
				 num7 = 4'b0111,
				 num8 = 4'b1000,
				 num9 = 4'b1001;
				 
	reg [31:0] CS, NCS1, NCS2, NCS3;
	
	//accept money
	always @ (*)
	begin
		case(CS)
			s0:
				case(WON)
					won0: NCS1 = s0;
					won1: NCS1 = s1;
					won5: NCS1 = s5;
					won6: NCS1 = s6;
					won10: NCS1 = s10;
					won11: NCS1 = s11;
					won15: NCS1 = s15;
					won16: NCS1= s16;
					default: NCS1 = s0;
				endcase
			s1:
				case(WON)
					won0: NCS1 = s1;
					won1: NCS1 = s2;
					won5: NCS1 = s6;
					won6: NCS1 = s7;
					won10: NCS1 = s11;
					won11: NCS1 = s12;
					won15: NCS1 = s16;
					won16: NCS1 = s17;
					default: NCS1 = s20;
				endcase
			s2:
				case(WON)
					won0: NCS1 = s2;
					won1: NCS1 = s3;
					won5: NCS1 = s7;
					won6: NCS1 = s8;
					won10: NCS1 = s12;
					won11: NCS1 = s13;
					won15: NCS1 = s17;
					won16: NCS1 = s18;
					default: NCS1 = s20;
				endcase
			s3:
				case(WON)
					won0: NCS1 = s3;
					won1: NCS1 = s4;
					won5: NCS1 = s8;
					won6: NCS1 = s9;
					won10: NCS1 = s13;
					won11: NCS1 = s14;
					won15: NCS1 = s18;
					won16: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s4:
				case(WON)
					won0: NCS1 = s4;
					won1: NCS1 = s5;
					won5: NCS1 = s9;
					won6: NCS1 = s10;
					won10: NCS1 = s14;
					won11: NCS1 = s15;
					won15: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s5:
				case(WON)
					won0: NCS1 = s5;
					won1: NCS1 = s6;
					won5: NCS1 = s10;
					won6: NCS1 = s11;
					won10: NCS1 = s15;
					won11: NCS1 = s16;
					default: NCS1 = s20;
				endcase
			s6:
				case(WON)
					won0: NCS1 = s6;
					won1: NCS1 = s7;
					won5: NCS1 = s11;
					won6: NCS1 = s12;
					won10: NCS1 = s16;
					won11: NCS1 = s17;
					default: NCS1 = s20;
				endcase
			s7:
				case(WON)
					won0: NCS1 = s7;
					won1: NCS1 = s8;
					won5: NCS1 = s12;
					won6: NCS1 = s13;
					won10: NCS1 = s17;
					won11: NCS1 = s18;
					default: NCS1 = s20;
				endcase
			s8:
				case(WON)
					won0: NCS1 = s8;
					won1: NCS1 = s9;
					won5: NCS1 = s13;
					won6: NCS1 = s14;
					won10: NCS1 = s18;
					won11: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s9:
				case(WON)
					won0: NCS1 = s9;
					won1: NCS1 = s10;
					won5: NCS1 = s14;
					won6: NCS1 = s15;
					won10: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s10:
				case(WON)
					won0: NCS1 = s10;
					won1: NCS1 = s11;
					won5: NCS1 = s15;
					won6: NCS1 = s16;
					default: NCS1 = s20;
				endcase
			s11:
				case(WON)
					won0: NCS1 = s11;
					won1: NCS1 = s12;
					won5: NCS1 = s16;
					won6: NCS1 = s17;
					default: NCS1 = s20;
				endcase
			s12:
				case(WON)
					won0: NCS1 = s12;
					won1: NCS1 = s13;
					won5: NCS1 = s17;
					won6: NCS1 = s18;
					default: NCS1 = s20;
				endcase
			s13:
				case(WON)
					won0: NCS1 = s13;
					won1: NCS1 = s14;
					won5: NCS1 = s18;
					won6: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s14:
				case(WON)
					won0: NCS1 = s14;
					won1: NCS1 = s15;
					won5: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s15:
				case(WON)
					won0: NCS1 = s15;
					won1: NCS1 = s16;
					default: NCS1 = s20;
				endcase
			s16:
				case(WON)
					won0: NCS1 = s16;
					won1: NCS1 = s17;
					default: NCS1 = s20;
				endcase
			s17:
				case(WON)
					won0: NCS1 = s17;
					won1: NCS1 = s18;
					default: NCS1 = s20;
				endcase
			s18:
				case(WON)
					won0: NCS1 = s18;
					won1: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s19:
				case(WON)
					won0: NCS1 = s19;
					default: NCS1 = s20;
				endcase
			s20:
				NCS1 = s20;
			default: NCS1 = s0;
		endcase
	end
	
	//dispense coffee
	always @(*)
	begin
		if(coffee)
		begin
			case(NCS1)
				s6: begin NCS2 = s0; coffee_add = 1'b1; end
				s7: begin NCS2 = s1; coffee_add = 1'b1; end
				s8: begin NCS2 = s2; coffee_add = 1'b1; end
				s9: begin NCS2 = s3; coffee_add = 1'b1; end
				s10: begin NCS2 = s4; coffee_add = 1'b1; end
				s11: begin NCS2 = s5; coffee_add = 1'b1; end
				s12: begin NCS2 = s6; coffee_add = 1'b1; end
				s13: begin NCS2 = s7; coffee_add = 1'b1; end
				s14: begin NCS2 = s8; coffee_add = 1'b1; end
				s15: begin NCS2 = s9; coffee_add = 1'b1; end
				s16: begin NCS2 = s10; coffee_add = 1'b1; end
				s17: begin NCS2 = s11; coffee_add = 1'b1; end
				s18: begin NCS2 = s12; coffee_add = 1'b1; end
				s19: begin NCS2 = s13; coffee_add = 1'b1; end
				s20: begin  NCS2 = s14; coffee_add = 1'b1; end
				default: NCS2 = NCS1;
			endcase
		end
		else begin NCS2 = NCS1; coffee_add <= 1'b0; end
	end
	
	
	//change out
	always @(*)
	begin
		if(change) NCS3 = s0;
		else NCS3 = NCS2;
	end
	
	always @(posedge clk)
	begin
		if(reset) CS = s0;
		else CS = NCS3;
	end
	
	//result out
	always @(*)
	begin
		case(CS)
			s0: begin HEX1 = num0; HEX0 = num0; end
			s1: begin HEX1 = num0; HEX0 = num1; end
			s2: begin HEX1 = num0; HEX0 = num2; end
			s3: begin HEX1 = num0; HEX0 = num3; end
			s4: begin HEX1 = num0; HEX0 = num4; end
			s5: begin HEX1 = num0; HEX0 = num5; end
			s6: begin HEX1 = num0; HEX0 = num6; end
			s7: begin HEX1 = num0; HEX0 = num7; end
			s8: begin HEX1 = num0; HEX0 = num8; end
			s9: begin HEX1 = num0; HEX0 = num9; end
			s10: begin HEX1 = num1; HEX0 = num0; end
			s11: begin HEX1 = num1; HEX0 = num1; end
			s12: begin HEX1 = num1; HEX0 = num2; end
			s13: begin HEX1 = num1; HEX0 = num3; end
			s14: begin HEX1 = num1; HEX0 = num4; end
			s15: begin HEX1 = num1; HEX0 = num5; end
			s16: begin HEX1 = num1; HEX0 = num6; end
			s17: begin HEX1 = num1; HEX0 = num7; end
			s18: begin HEX1 = num1; HEX0 = num8; end
			s19: begin HEX1 = num1; HEX0 = num9; end
			s20: begin HEX1 = num2; HEX0 = num0; end
		endcase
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
	
	

	
