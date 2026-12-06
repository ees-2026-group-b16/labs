module nand_latch(s, r, q, q_n);
	input		s, r;
	output	q, q_n;
	
	c_nand2 nand2_1(.a(s), .b(q_n), .y(q));
	c_nand2 nand2_2(.a(r), .b(q), .y(q_n));
endmodule
