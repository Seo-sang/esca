`define S0 8'b0000_0001
`define S1 8'b0000_0010
`define S2 8'b0000_0100
`define S3 8'b0000_1000
`define S4 8'b0001_0000
`define S5 8'b0010_0000
`define S6 8'b0100_0000
`define S7 8'b1000_0000
`define SR 8'b0000_0000

module assign6(
					input [9:0] SW,
					input CLOCK_50,
					output [9:0] LEDG
);
	wire reset;
	wire inclk;
	wire dir;
	wire outclk;
	
	assign reset = SW[9];
	assign inclk = CLOCK_50;
	assign dir = SW[0];
	assign LEDG[9:8] = 2'b0;
	
	modifiy_clock mc(
							.inclk(inclk),
							.outclk(outclk)
	);
	
	dir_decision dd(
							.reset(reset),
							.clk(outclk),
							.dir(dir),
							.LED(LEDG[7:0])
	);

endmodule

module modifiy_clock(
							input inclk,
							output reg outclk
);
	parameter limit = 22'b1111_1111_1111_1111_1111;
	reg [21:0] count;
	
	always @(posedge inclk)
	begin
		if(count == limit) begin
			outclk <= ~outclk;
			count <= 22'b0;
		end
		else count <= count + 22'b1;
	end

endmodule

module dir_decision(
							input reset, clk, dir,
							output reg [7:0] LED
);
	wire [7:0] ltor_result, rtol_result;
	
	left_to_right ltor (
								.reset(reset),
								.clk(clk),
								.LED(ltor_result));

	right_to_left rtol (
					.reset(reset),
					.clk(clk),
					.LED(rtol_result));		
	
	always @(*)
	begin
		if(dir == 1'b1) LED = ltor_result;
		else LED = rtol_result;
	end
	
endmodule

module left_to_right(
						input reset, clk,
						output reg [7:0] LED
);
	
	always @(posedge clk)
	begin
		if(reset) LED = `SR;
		else begin
			case(LED)
				`S0 : LED = `S1;
				`S1 : LED = `S2;
				`S2 : LED = `S3;
				`S3 : LED = `S4;
				`S4 : LED = `S5;
				`S5 : LED = `S6;
				`S6 : LED = `S7;
				`S7 : LED = `S0;
				default : LED = `S0;
			endcase
		end
	end
	
endmodule


module right_to_left(
						input reset, clk,
						output reg [7:0] LED
);
	
	always @(posedge clk)
	begin
		if(reset) LED = `SR;
		else begin
			case(LED)
				`S0 : LED = `S7;
				`S1 : LED = `S0;
				`S2 : LED = `S1;
				`S3 : LED = `S2;
				`S4 : LED = `S3;
				`S5 : LED = `S4;
				`S6 : LED = `S5;
				`S7 : LED = `S6;
				default : LED = `S0;
			endcase
		end
	end
	
endmodule