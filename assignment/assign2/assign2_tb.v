module tb_assign2();

	reg SW[0];
	reg SW[1];
	reg SW[2];
	reg SW[3];

	wire HEX0_D[0];
	wire HEX0_D[1];
	wire HEX0_D[2];
	wire HEX0_D[3];
	wire HEX0_D[4];
	wire HEX0_D[5];
	wire HEX0_D[6];

	assign2	iassign2(
		SW[0], SW[1], SW[2], SW[3], HEX0_D[0], HEX0_D[1], HEX0_D[2], HEX0_D[3], HEX0_D[4], HEX0_D[5], HEX0_D[6]);

	initial 
	begin
		SW[0] <= 0;
		SW[1] <= 0;
		SW[2] <= 0;
		SW[3] <= 0;
			#100;
	end
endmodule