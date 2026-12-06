module project_5_tb;
	reg 				clk, rst_n, preset_n, en;
	wire [15:0]		y;
	wire				tc;
	
	// `define SIMULATION_BEHAVIORAL
	`define SIMULATION_STRUCTURAL
	
	`ifdef SIMULATION_BEHAVIORAL
		project_5_beh counter_1(.clk(clk), .rst_n(rst_n), .preset_n(preset_n), .en(en), .y(y), .tc(tc));
	`elsif SIMULATION_STRUCTURAL
		project_5_struct counter_1(.clk(clk), .rst_n(rst_n), .preset_n(preset_n), .en(en), .y(y), .tc(tc));
	`endif
	
	always #10 clk = ~clk;
	
	initial begin
		$dumpfile("project_5.vcd");
		$dumpvars(0, project_5_tb);
		$monitor("t=%0t, rst_n=%b, en=%b, y=%h, tc=%b", $time, rst_n, en, y, tc);

		clk <= 0; en <= 1; preset_n <= 1; rst_n <= 0;	// we *must* reset the counter first
		#25 rst_n <= 1;
		#100;
		
		// Test reset
		#25 rst_n <= 0;
		#25 rst_n <= 1;
		#50;
		
		// Test enabled
		en <= 0;
		#25;
		
		// Test preset and tc
		en <= 1; preset_n <= 0;
		#25;
		
		$display("Test complete");
		$finish;
	end
endmodule
