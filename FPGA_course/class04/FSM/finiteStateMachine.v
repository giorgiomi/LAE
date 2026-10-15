`define		halfPeriod_1_kHz	30'd62500

module finiteStateMachine(CLK_125M, PUSH_BTN_SS, PUSH_BTN_LR, B_LED, LED);

input		CLK_125M;
input		PUSH_BTN_SS;
input		PUSH_BTN_LR;

output	[3:0]	B_LED;
output	[7:0]	LED;

wire [2:0] wb_state; //wb_state register, from 0 to 4
wire w_clk_1kHz, w_monostable_SS, w_monostable_LR, w_reset;

assign B_LED[0] = w_monostable_SS; //start/stop pulse
assign B_LED[1] = w_monostable_LR; //lap/reset pulse
assign B_LED[3] = w_reset; //reset

assign LED[0] = (wb_state == 3'd0)? 1 : 0; //FSM states
assign LED[1] = (wb_state == 3'd1)? 1 : 0;
assign LED[2] = (wb_state == 3'd2)? 1 : 0;
assign LED[3] = (wb_state == 3'd3)? 1 : 0;
assign LED[4] = (wb_state == 3'd4)? 1 : 0;

assign LED[7] = (wb_state == 3'd3 || wb_state == 3'd4)? 1 : 0; // LAP wb_state
assign LED[6] = (wb_state == 3'd2 || wb_state == 3'd3)? 1 : 0; // RUN wb_state

// INPUTS -> 1 kHz clock feeds monostables (SS and LR)
Module_FrequencyDivider clock_1kHz(
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_1_kHz),
	.clk_out(w_clk_1kHz)
);

Module_Monostable monostable_SS(
	.clk_in(w_clk_1kHz),
	.N(3'd5), // 5 ms
	.button(PUSH_BTN_SS),
	.out(w_monostable_SS)
);

Module_Monostable monostable_LR(
	.clk_in(w_clk_1kHz),
	.N(3'd5), // 5 ms
	.button(PUSH_BTN_LR),
	.out(w_monostable_LR)
);

// FSM
Module_Finite_State_Machine FSM(
	.qzt_clk(CLK_125M),
	.input_SS(w_monostable_SS),
	.input_LR(w_monostable_LR),
	.state(wb_state),
	.reset(w_reset)
);

endmodule
