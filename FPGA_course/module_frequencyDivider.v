module	Module_FrequencyDivider	(	clk_in,
					half_period,

					clk_out);

input		clk_in;
input	[29:0]	half_period;

output		clk_out;

reg		clk_out;

reg	[29:0]	counter;

always @(posedge clk_in) begin
	if (counter >= (half_period - 1)) begin
		counter <= 0;
		clk_out <= ~clk_out;
	end else
		counter <= counter + 1;
end

endmodule
