module pushLightSwitch	(CLK_125M, PUSHBUTTON, LED, LED_BUT);

input		CLK_125M;
input		PUSHBUTTON;

output		LED;
output 		LED_BUT;
assign 		LED_BUT = PUSHBUTTON;

Module_ToggleFF flip_flop (
	.qzt_clk(CLK_125M),
	.button(PUSHBUTTON),
	.out(LED)
);

endmodule
