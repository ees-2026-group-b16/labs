// Prefix with "c" = custom to avoid primitive name conflict
// with Verilog's std
module c_and2(a, b, y);
	input 	a, b;
	output	y;
	
	assign y = a & b;
endmodule
