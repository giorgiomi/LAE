module pushLightSwitch	(CLK_125M, PUSHBUTTON, LED, LED_BUT);

input		CLK_125M;
input		PUSHBUTTON;

wire w_clk_10;

output		LED;
output 		LED_BUT;
assign 		LED_BUT = PUSHBUTTON;

Module_FrequencyDivider clock_10Hz (
	.clk_in(CLK_125M),
	.half_period(30'd625000),
	.clk_out(w_clk_100)
);

Module_ToggleFF flip_flop (
	.qzt_clk(CLK_125M),
	.clk_count(w_clk_100),
	.button(PUSHBUTTON),
	.out(LED)
);

endmodule
