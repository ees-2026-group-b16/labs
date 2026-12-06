// Master-Slave JK-FF implementation
module ms_jk_ff(j, k, clk, preset_n, clear_n, q, q_n);
	input 		j, k, clk, preset_n, clear_n;
	output 		q, q_n;
	wire 			clk_n;
	
	assign clk_n = ~clk;
	
	// Set/Reset/Q/Q_not Master
	wire 			sm, rm, qm, qm_n;
	
	c_nandN #(3) nand3_1(.a({q_n, j, clk_n}), .y(sm));
	c_nandN #(3) nand3_2(.a({q, k, clk_n}), .y(rm));
	nand_latch_cp nand_latch_1(.s(sm), .r(rm), .preset_n(preset_n), .clear_n(clear_n), .q(qm), .q_n(qm_n));
	
	// Set/Reset Slave
	wire			ss, rs;
	
	c_nand2 nand2_1(.a(qm), .b(clk), .y(ss));
	c_nand2 nand2_2(.a(qm_n), .b(clk), .y(rs));
	nand_latch nand_latch_2(.s(ss), .r(rs), .q(q), .q_n(q_n));
endmodule
