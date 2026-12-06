module sr_ff(s, r, clk, preset, clear, q, q_not);
	input 		s, r, clk, preset, clear;
	output 		q, q_not;
	
	wire			r_enabled, s_enabled;
	
	c_nand2 nand2_1 (.a(clk), .b(r), .y(r_enabled));
	c_nand2 nand2_2 (.a(clk), .b(s), .y(s_enabled));
	
	c_nandN #(3) nand3_1 (.a({r_enabled, q_not, preset}), .y(q));
	c_nandN #(3) nand3_2 (.a({   s_enabled, q, clear  }), .y(q_not));
endmodule