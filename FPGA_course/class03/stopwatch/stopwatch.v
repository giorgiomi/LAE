`define	defaultHalfPeriod 30'd6250000
`define	halfPeriod_100_Hz 30'd625000
`define lim 8'd10 //counter has to count from 0 to 9 (10 digits)

module stopwatch(CLK_125M, SW, BUT_SS, BUT_L, BUT_R, LED);

input CLK_125M;
input SW;
input BUT_SS, BUT_L, BUT_R;
output [7:0] LED;

reg button_old;

wire [7:0] wb_word1, wb_word2, wb_multiplexer;
wire w_clock, w_clock_enabled;
wire w_carry1, w_carry2, w_carry3;
wire w_mono_SS, w_toggle_SS;
wire w_mono_L, w_toggle_L;
wire w_mono_R;

// START-STOP BUTTON
Module_Monostable monostable_SS (
    .qzt_clk(CLK_125M),
    .button(BUT_SS),
    .N(28'd12500000),
    .out(w_mono_SS)
);

Module_ToggleFF toggle_SS (
    .qzt_clk(CLK_125M),
    .button(w_mono_SS),
    .out(w_toggle_SS)
);

// LAP BUTTON
Module_Monostable monostable_L (
    .qzt_clk(CLK_125M),
    .button(BUT_L),
    .N(28'd12500000),
    .out(w_mono_L)
);

Module_ToggleFF toggle_L (
    .qzt_clk(CLK_125M),
    .button(w_mono_L),
    .out(w_toggle_L)
);

// RESET BUTTON
Module_Monostable monostable_R (
    .qzt_clk(CLK_125M),
    .button(BUT_R),
    .N(28'd12500000),
    .out(w_mono_R)
);

// CLOCK GENERATION
Module_FrequencyDivider clock_generator (
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_100_Hz),
	.clk_out(w_clock)
);

assign w_clock_enabled = w_clock && w_toggle_SS;

Module_SyncCounter counter_cent (
	.qzt_clk(CLK_125M),
	.clk_in(w_clock_enabled),
	.limit(`lim),
	.out(wb_word1[3:0]),
	.carry(w_carry1),
    .reset(w_mono_R)
);

Module_SyncCounter counter_dec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry1),
	.limit(`lim),
	.out(wb_word1[7:4]),
	.carry(w_carry2),
    .reset(w_mono_R)
);

Module_SyncCounter counter_sec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry2),
	.limit(`lim),
	.out(wb_word2[3:0]),
	.carry(w_carry3),
    .reset(w_mono_R)
);

Module_SyncCounter counter_decsec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry3),
	.limit(`lim),
	.out(wb_word2[7:4]),
    .reset(w_mono_R)
);

Module_Multiplexer multiplexer (
	.clk_in(CLK_125M),
	.switch(SW),
	.in1(wb_word1),
	.in2(wb_word2),
	.out(wb_multiplexer)
);

// LATCH (LAP)
Module_Latch latch(
	.clk_in(CLK_125M),
	.enable(w_toggle_L),
	.in(wb_multiplexer),
	.out(LED)
);


endmodule
