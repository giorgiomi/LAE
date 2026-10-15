`define	halfPeriod_100_Hz 30'd625000
`define	halfPeriod_1_kHz 30'd62500
`define lim 8'd10

module startStopLapResetChrono_OLED	(	CLK_125M,
					SW,
					PUSH_BTN_SS, PUSH_BTN_LR,

					B_LED,
					LED,
					OLED_CSEL,
					OLED_MODE,
					OLED_RSET,
					OLED_SCLK,
					OLED_SDIN,
					OLED_VSCR,
					OLED_VLOG,);

input		CLK_125M;
input		SW;
input		PUSH_BTN_SS;
input		PUSH_BTN_LR;

output	[3:0]	B_LED;
output	[7:0]	LED;
output OLED_CSEL, OLED_MODE, OLED_RSET, OLED_SCLK, OLED_SDIN, OLED_VSCR, OLED_VLOG;

wire w_clk_1kHz;
wire w_monostable_SS, w_monostable_LR;
wire w_startStop, w_lapFlag, w_reset;

wire w_carry_10Hz, w_carry_1Hz, w_carry_01Hz;

wire [2:0] wb_state;
wire [15:0]	wb_counter;
wire [15:0]	wb_counter_toShow;

assign w_lapFlag = (wb_state == 3'd3 || wb_state == 3'd4)? 1 : 0; // LAP state
assign w_startStop = (wb_state == 3'd2 || wb_state == 3'd3)? 1 : 0; // RUN state

// //  assign to LEDs for debugging
// assign B_LED[0] = w_monostable_SS; //start/stop pulse
// assign B_LED[1] = w_monostable_LR; //lap/reset pulse
// assign B_LED[3] = w_reset; //reset

// assign LED[0] = (wb_state == 3'd0)? 1 : 0; //FSM states
// assign LED[1] = (wb_state == 3'd1)? 1 : 0;
// assign LED[2] = (wb_state == 3'd2)? 1 : 0;
// assign LED[3] = (wb_state == 3'd3)? 1 : 0;
// assign LED[4] = (wb_state == 3'd4)? 1 : 0;

// assign LED[7] = (wb_state == 3'd3 || wb_state == 3'd4)? 1 : 0; // LAP wb_state
// assign LED[6] = (wb_state == 3'd2 || wb_state == 3'd3)? 1 : 0; // RUN wb_state


// INPUTS -> 1 kHz clock feeds monostables (SS and LR)
Module_FrequencyDivider clock_1kHz(
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_1_kHz),
	.clk_out(w_clk_1kHz)
);

Module_Monostable monostable_SS(
	.clk_in(w_clk_1kHz),
	.N(3'd5), // 5 ms
	.monostable_input(PUSH_BTN_SS),
	.monostable_output(w_monostable_SS)
);

Module_Monostable monostable_LR(
	.clk_in(w_clk_1kHz),
	.N(3'd5), // 5 ms
	.monostable_input(PUSH_BTN_LR),
	.monostable_output(w_monostable_LR)
);

// FSM
Module_Finite_State_Machine FSM(
	.qzt_clk(CLK_125M),
	.input_SS(w_monostable_SS),
	.input_LR(w_monostable_LR),
	.state(wb_state),
	.reset(w_reset)
);

// CLOCK GENERATION -> counting
Module_FrequencyDivider clock_generator (
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_100_Hz),
	.clk_out(w_clock)
);

assign w_clock_enabled = w_clock && w_startStop;

Module_SynchroCounter_8_bit_SR counter_100Hz (
	.qzt_clk(CLK_125M),
	.clk_in(w_clock_enabled),
	.limit(`lim),
	.out(wb_counter[3:0]),
	.carry(w_carry_10Hz),
    .reset(w_reset)
);

Module_SynchroCounter_8_bit_SR counter_10Hz (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry_10Hz),
	.limit(`lim),
	.out(wb_counter[7:4]),
	.carry(w_carry_1Hz),
    .reset(w_reset)
);

Module_SynchroCounter_8_bit_SR counter_1Hz (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry_1Hz),
	.limit(`lim),
	.out(wb_counter[11:8]),
	.carry(w_carry_01Hz),
    .reset(w_reset)
);

Module_SynchroCounter_8_bit_SR counter_01Hz (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry_01Hz),
	.limit(`lim),
	.out(wb_counter[15:12]),
    .reset(w_reset)
);

// LATCH -> for lap
Module_Latch_16_bit latch (
	.clk_in(CLK_125M),
	.holdFlag(w_lapFlag),
	.twoByteInput(wb_counter),
	.twoByteOuput(wb_counter_toShow)
);

// DRIVER OLED
Driver_OLED driver_OLED_instance (
				.gclk(CLK_125M),
				.four_digit_input(wb_counter_toShow),
				.lap_flag(w_lapFlag),
				.oled_csel(OLED_CSEL),
				.oled_mode(OLED_MODE),
				.oled_rset(OLED_RSET),
				.oled_sclk(OLED_SCLK),
				.oled_sdin(OLED_SDIN),
				.oled_vscr(OLED_VSCR),
				.oled_vlog(OLED_VLOG)
);

endmodule
