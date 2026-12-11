`define R0      18'd102400
`define Rend    18'd10240

module Module_VCO	(	
	input qzt_clk,
	input clk_sample,
    input signed [11:0] in,

    output reg signed [11:0] out
);

reg clk_sample_old;
reg signed [17:0] R;

always @(posedge qzt_clk) begin
    if (!clk_sample_old & clk_sample) begin
        if (R > `R0) begin
            R <= 0;
            out <= 12'd1024;
        end else if (R >= `Rend) begin
            out <= 0;
        end
        R <= R + in;
    end
    clk_sample_old <= clk_sample;
end

endmodule
