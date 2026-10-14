`define		period_1_kHz	30'd62500

module finiteStateMachine(CLK_125M, PUSH_BTN_SS, PUSH_BTN_LR, B_LED, LED);

input		CLK_125M;
input		PUSH_BTN_SS;
input		PUSH_BTN_LR;

output	[3:0]	B_LED;
output	[7:0]	LED;

wire [2:0] wb_state; //wb_state register, from 0 to 4
wire w_monostable_SS, w_monostable_LR, w_reset;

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

Module_Monostable monostable_SS(
	.clk_in(CLK_125M),
	.N(28'd12500000), // 100 ms
	.monostable_input(PUSH_BTN_SS),
	.monostable_output(w_monostable_SS)
);

Module_Monostable monostable_LR(
	.clk_in(CLK_125M),
	.N(28'd12500000),
	.monostable_input(PUSH_BTN_LR),
	.monostable_output(w_monostable_LR)
);

Module_Finite_State_Machine FSM(
	.qzt_clk(CLK_125M),
	.input_SS(w_monostable_SS),
	.input_LR(w_monostable_LR),
	.state(wb_state),
	.reset(w_reset)
);



endmodule
