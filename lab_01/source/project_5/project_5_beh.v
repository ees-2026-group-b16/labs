module project_5_beh (clk, rst_n, preset_n, en, y, tc);
	input						clk, rst_n, preset_n, en;
	output reg[15:0]		y;
	output					tc;
	
	always @ (posedge clk) begin
		if (!rst_n) y <= 0;
		else if (!preset_n) y <= -1; // Filled with 1s
		else if (en) y <= y + 1;
	end
	assign tc = &y;
endmodule
