module c_andN #(parameter N=3) (a, y);
	input	[N-1:0]		a;
	output				y;
	
	wire	[N-3:0]		intermediate;
	
	c_and2 and2_0(.a(a[0]), .b(a[1]), .y(intermediate[0]));
	
	genvar i;
	generate
		for (i = 2; i < N - 1; i = i + 1) begin : gen_and2
			c_and2 and2(.a(a[i]), .b(intermediate[i-2]), .y(intermediate[i-1]));
		end
	endgenerate
	
	c_and2 and2_N(.a(a[N-1]), .b(intermediate[N-3]), .y(y));
endmodule
