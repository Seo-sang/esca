module class_lab0(
	input a, b, c,
	output y);
	
	assign y = ~a & ~b & ~c |
					a & ~b & ~c |
					a & ~b & c;
endmodule