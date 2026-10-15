module pushLightSwitch	(CLK_125M, PUSHBUTTON, LED, LED_BUT);

input		CLK_125M;
input		PUSHBUTTON;

output		LED;
output 		LED_BUT;
assign 		LED_BUT = PUSHBUTTON;

wire w_mono;

Module_Monostable monostable (
	.qzt_clk(CLK_125M),
	.button(PUSHBUTTON),
	.N(28'd12500000), //100 ms
	.out(w_mono)
);

Module_ToggleFF flip_flop (
	.qzt_clk(CLK_125M),
	.button(w_mono),
	.out(LED)
);

endmodule
