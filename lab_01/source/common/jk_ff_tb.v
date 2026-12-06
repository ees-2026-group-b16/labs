module jk_ff_tb;
	
	reg	j, k, clk, preset, clear;
	wire 	q, q_not;
	
	jk_ff ff(j, k, clk, preset, clear, q, q_not);
	
	initial begin
		clk <= 0;
		j <= 0; k <= 0; preset <= 1; clear <= 0;
		#5 clear = 1;
		
		// test j/k
		j <= 1; k <= 0; #5; clk <= 1; #5; clk <= 0;
		j <= 0; k <= 1; #5; clk <= 1; #5; clk <= 0;
		j <= 1; k <= 1; #5; clk <= 1; #5; clk <= 0;
		
		// test preset
		preset <= 0; #5; clk <= 1; #5; clk <= 0;
		preset <= 1; #5; clk <= 1; #5; clk <= 0;
		
		$finish;
	end
	
endmodule
