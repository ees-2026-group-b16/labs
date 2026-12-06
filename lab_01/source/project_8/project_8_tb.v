module project_8_tb;

	reg a_s;
	reg b_s;
	wire y_s;
	
	project_8 and2 (.a(a_s), .b(b_s), .y(y_s));
	
	initial begin
		$dumpfile("project_8.vcd");
		$dumpvars(0, project_8_tb);

		a_s = 0; b_s = 0; #5;
		a_s = 0; b_s = 1; #5;
		a_s = 1; b_s = 0; #5;
		a_s = 1; b_s = 1; #5;

		$display("Test complete");
		$finish;
	end
	
endmodule
