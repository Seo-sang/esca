module assign3(
		input CLOCK_50,
		input [9:0]SW,
		input [2:0]BUTTON,
		output [6:0]HEX1_D
);
	
	wire clk, reset, btn, out1;
	wire [2:0] out2;
	
	assign clk = CLOCK_50;
	assign reset = SW[0];
	assign btn = BUTTON[0];
	
	one_pulse_generator opg(btn, clk, reset, out1);
	counter c(out1, clk, reset, out2);
	display_logic dl(out2, HEX1_D);

endmodule


module one_pulse_generator(
	input btn, clk, reset,
	output out);
	
	reg [1:0] CS;
	wire [1:0] NS;
	
	//next state logic
	assign NS[1] = CS[0] & btn |
						CS[1] & ~CS[0] & btn;
	assign NS[0] = ~CS[0] & btn |
						CS[1] & CS[0] & btn;
	
	//flip-flop
	always @ (posedge clk)
	begin
		if(!reset) CS <= NS;
		else CS <= 2'b0; //if press reset, current state is S0
	end
	
	//output logic
	assign out = CS[1] & ~CS[0];

endmodule


//my logic
/*
module one_pulse_generator(
	input btn, clk, reset,
	output out);
	
	reg [1:0] CS;
	wire [1:0] NS;
	
	//next state logic
	assign NS[1] = ~CS[1] & CS[0] & ~btn;
	assign NS[0] = ~CS[1] & btn;
	
	//flip-flop
	always @ (posedge clk)
	begin
		if(!reset) CS <= NS;
		else CS <= 2'b0; //if press reset, current state is S0
	end
	
	//output logic
	assign out = CS[1] & ~CS[0];

endmodule
*/


module counter(
	input in, clk, reset,
	output [2:0] out
);
	reg [2:0] CS;
	wire [2:0] NS;

	//next state logic
	assign NS[2] = CS[2] & ~CS[0] |
						 CS[2] & ~CS[1] |
						 CS[2] * ~in |
						 ~CS[2] & CS[1] & CS[0] & in;
						 
	assign NS[1] = CS[1] & ~CS[0] |
						 CS[1] & ~in |
						 ~CS[1] & CS[0] & in;
						 
	assign NS[0] = ~CS[0] & in | 
						 CS[0] & ~in;
	
	//flip-flop
	always @ (posedge clk)
	begin
		if(!reset) CS <= NS;
		else CS <= 3'b000;
	end
	
	//output logic
	assign out = CS;

endmodule	
	
module display_logic(
	input [2:0] in,
	output [6:0] out
);

	//reg
	reg [6:0] OUTPUT_TEMP;
	
	assign out = ~OUTPUT_TEMP;
	
	always @ (*)
	begin
	case(in)
	3'b000: OUTPUT_TEMP = 7'b011_1111;
	3'b001: OUTPUT_TEMP = 7'b000_0110;
	3'b010: OUTPUT_TEMP = 7'b101_1011;
	3'b011: OUTPUT_TEMP = 7'b100_1111;
	3'b100: OUTPUT_TEMP = 7'b110_0110;
	3'b101: OUTPUT_TEMP = 7'b110_1101;
	3'b110: OUTPUT_TEMP = 7'b111_1101;
	3'b111: OUTPUT_TEMP = 7'b000_0111;
	default : OUTPUT_TEMP = 7'b000_0000;
	endcase
	end
	

endmodule