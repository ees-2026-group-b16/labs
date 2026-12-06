module project_1_tb;

	reg a_s;
	reg b_s;
	wire y_s;
	
	c_and2 and2_1 (.a(a_s), .b(b_s), .y(y_s));
	
	initial begin
		$dumpfile("project_1.vcd");
		$dumpvars(0, project_1_tb);

		a_s = 0; b_s = 0; #5;
		a_s = 0; b_s = 1; #5;
		a_s = 1; b_s = 0; #5;
		a_s = 1; b_s = 1; #5;

		$display("Test complete");
		$finish;
	end
	
endmodule
