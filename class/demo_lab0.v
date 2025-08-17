module demo_lab0(
	input [9:0] SW,
	output [6:0] HEX0_D
	);
	
	reg [6:0] hex0_temp;
	
	always @ (*)
	begin
		if (SW[0] == 1'b0) hex0_temp = 7'b000_0110;
		else hex0_temp = 7'b101_1011;
	end
	
	assign HEX0_D = ~hex0_temp;
	

endmodule