module jk_ff(j, k, clk, preset, clear_n, q, q_n);
	input 		j, k, clk, preset, clear_n;
	output 		q, q_n;
	
	wire			s, r;
	
	c_nandN #(3) nand3_1 (.a({clk, j, q_n}), .y(s));
	c_nandN #(3) nand3_2 (.a({ clk, k, q }), .y(r));
	
	nand_latch_cp nand_latch_1(.s(s), .r(r), .preset(preset), .clear_n(clear_n), .q(q), .q_n(q_n));
endmodule
