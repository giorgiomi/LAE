module Module_HarmonicOscillator	(	qzt_clk, 
						clk_in,
						k,
						loadBoundaryCondition,
						boundaryCondition,

						flipSign,
						wave);

input			qzt_clk;
input			clk_in;
input		[3:0]	k;
input			loadBoundaryCondition;
input signed		[23:0]	boundaryCondition;

output reg signed	[23:0]	wave;
output reg			flipSign;

reg 			clk_in_old;
reg			loadBoundaryCondition_old;	
reg signed	[23:0]	wave_old;


always @(posedge qzt_clk) begin
	if (~clk_in_old & clk_in) begin
		if (~loadBoundaryCondition_old & loadBoundaryCondition) begin
			wave <= boundaryCondition;
			wave_old <= boundaryCondition - (boundaryCondition >>> (k+1));
		end
		else begin
			if (wave_old[23] == 1 && wave[23] == 0) flipSign <= 1;
			else flipSign <= 0;

			wave <= (wave <<< 1) - (wave >>> k) - wave_old;
			wave_old <= wave;
		end
		loadBoundaryCondition_old <= loadBoundaryCondition;
	end
	clk_in_old <= clk_in;
end

endmodule

module Module_Differentiator(clk_in, x, y, sampleFlag);

input clk_in;
input sampleFlag;
input signed [11:0] x;
output reg signed [11:0] y;

reg signed [11:0] x_old;

reg sampleFlag_old;

always @(posedge clk_in) begin
    if (!sampleFlag_old & sampleFlag) begin
        y <= x - x_old;
        x_old <= x;
    end
    sampleFlag_old <= sampleFlag;
end

endmodule
