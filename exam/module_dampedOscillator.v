module Module_DampedOscillator	(	
    input qzt_clk, 
	input clk_in,
	input loadBC,
	input signed [23:0] BC,

	output reg signed [23:0] wave
);

reg clk_in_old;
reg	loadBC_old;	
reg signed [23:0] wave_old;

always @(posedge qzt_clk) begin
	if (~clk_in_old & clk_in) begin
		if (~loadBC_old & loadBC) begin
            // y[n-1] = A
			wave_old <= BC;
            // y[n] = (1 - 2 * eps) * A
			wave <= BC - (BC >>> 9); 
		end
		else begin
            // y_n = 2 * (1 - 2* eps - del) * y[n-1] - (1 - 2 * del) * y[n-2]
			wave <= (wave <<< 1) - (wave >>> 8) - (wave >>> 4'd12) - wave_old + (wave_old >>> 4'd12);
			wave_old <= wave;
		end
		loadBC_old <= loadBC;
	end
	clk_in_old <= clk_in;
end

endmodule
