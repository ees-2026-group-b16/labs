module c_nandN #(parameter N=3) (a, y);
	input	[N-1:0]		a;
	output				y;
	wire					intermediate;
	
	c_andN #(N) andN_1(.a(a), .y(intermediate));
	assign y = ~intermediate;
endmodule
