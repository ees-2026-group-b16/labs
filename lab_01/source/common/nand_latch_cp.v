module nand_latch_cp(s, r, clear_n, preset_n, q, q_n);
	input		s, r, clear_n, preset_n;
	output	q, q_n;
	
	c_nandN #(3) nand3_1(.a({s, q_n, preset_n}), .y(q));
	c_nandN #(3) nand3_2(.a({ r, q, clear_n  }), .y(q_n));
endmodule
