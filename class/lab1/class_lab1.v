module class_lab1(
	input CLOCK_50,
	input [9:0] SW,
	output [9:0] LEDG
	
);

wire reset;
wire clk;
wire [25:0] ns;
reg [25:0] cs;

assign LEDG[0] = cs[25];
assign LEDG[1] = cs[24];
assign LEDG[2] = cs[23];
assign LEDG[3] = cs[22];

assign reset = SW[0];
assign clk = CLOCK_50;

assign ns = cs + 26'b1;

always @(posedge clk)
begin
	cs[25:0] <= ns[25:0];
end

endmodule