// I have added `preset`, which was not included in the original task,
// just so we can also test whether or not terminal count works.
// Preset is shared amoung all flip-flops
module project_5_struct(clk, rst_n, preset_n, en, y, tc);
	input 					clk, rst_n, preset_n, en;
	output [15:0]			y;
	output					tc;
	
	wire [14:0]				toggle;
	wire						clk_enabled;
	
	c_and2 and2_clk(.a(clk), .b(en), .y(clk_enabled));
	
	ms_jk_ff ff_0(.clk(clk_enabled), .j(1), .k(1), .clear_n(rst_n), .preset_n(preset_n), .q(y[0]));
	assign toggle[0] = y[0];
	
	genvar i;
	generate
		for (i = 1; i < 15; i = i + 1) begin : gen_toggle
			c_and2 and2(.a(toggle[i-1]), .b(y[i]), .y(toggle[i]));
		end
	endgenerate
	
	generate
		for (i = 1; i < 16; i = i + 1) begin : gen_ff
			ms_jk_ff ff(.clk(clk_enabled), .j(toggle[i-1]), .k(toggle[i-1]), .clear_n(rst_n), .preset_n(preset_n), .q(y[i]));
		end
	endgenerate

	c_andN #(16) and_tc(.a(y), .y(tc));
endmodule
