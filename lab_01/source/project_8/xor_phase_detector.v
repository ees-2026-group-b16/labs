module xor_phase_detector(
	input clk,
	input ref,
	output dn,
	output up
);

assign dn = clk xor ref;
assign up = not(dn);

endmodule;