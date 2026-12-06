module c_nand2(a, b, y);
	input			a, b;
	output		y;
	
	wire			i_1;
	
	c_and2 and2_1 (.a(a), .b(b), .y(i_1));
	
	assign y = ~i_1;
endmodule
