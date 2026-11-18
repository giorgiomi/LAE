module Module_NotchFilter	(	
	input qzt_clk,
	input clk_in,
	input [3:0] k,
	input signed [23:0] Vin,

	output reg signed [23:0] Vout
);

reg clk_in_old;
reg signed [23:0] Vin_old;
reg signed [23:0] Vin_old_old;
reg signed [23:0] Vout_old;

always @(posedge qzt_clk) begin
	if (!clk_in_old & clk_in) begin
		Vout <= Vin + Vin_old_old - Vout_old + (Vout_old >>> (k-1));
		Vin_old_old <= Vin_old;
		Vin_old <= Vin;
		Vout_old <= Vout;
	end
	clk_in_old <= clk_in;
end


endmodule
