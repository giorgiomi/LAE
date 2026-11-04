module Module_LowPassFilter	(	qzt_clk,
					clk_in,
					k,
					Vin,

					Vout);

input					qzt_clk;
input					clk_in;
input			[3:0]	k;
input signed	[23:0]	Vin;

output reg signed	[23:0]	Vout;

reg	signed 		[23:0]	Vout_old;
reg		clk_in_old;


always @(posedge qzt_clk) begin
	if (!clk_in_old & clk_in) begin
		Vout <= Vout - (Vout >>> k) + (Vin >>> k); // 1st order
		// Vout <= Vout_old - (Vout_old >>> k) + (Vout_old >>> ((k << 1) + 1)) + (Vin >>> k) - (Vin >>> ((k << 1) + 2)); //2nd order
		// Vout_old <= Vout;
	end
	clk_in_old <= clk_in;
end

endmodule
