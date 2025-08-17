
 	input [9:0] SW,
	output [6:0] HEX0_D
);

	reg [6:0] HEX_TEMP;
	  
	assign HEX0_D = ~HEX_TEMP;
	
	always @ (*)
	begin
		if(SW[9] == 1'b1) HEX_TEMP = 7'b110_0111;
		else if(SW[8] == 1'b1) HEX_TEMP = 7'b111_1111;
		else if(SW[7] == 1'b1) HEX_TEMP = 7'b000_0111;
		else if(SW[6] == 1'b1) HEX_TEMP = 7'b111_1101;
		else if(SW[5] == 1'b1) HEX_TEMP = 7'b110_1101;
		else if(SW[4] == 1'b1) HEX_TEMP = 7'b110_0110;
		else if(SW[3] == 1'b1) HEX_TEMP = 7'b100_1111;
		else if(SW[2] == 1'b1) HEX_TEMP = 7'b101_1011;
		else if(SW[1] == 1'b1) HEX_TEMP = 7'b000_0110;
		else if(SW[0] == 1'b1) HEX_TEMP = 7'b011_1111;
		else HEX_TEMP = 7'b000_0000;
	end


endmodule