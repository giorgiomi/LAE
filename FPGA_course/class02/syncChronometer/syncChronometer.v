`define	defaultHalfPeriod 30'd6250000
`define	halfPeriod_100_Hz 30'd625000
`define lim 8'd10

module syncChronometer(CLK_125M, SW, LED);

input CLK_125M;
input SW;
output [7:0] LED;

wire [7:0] wb_word1, wb_word2;

wire w_clock;
wire w_carry1, w_carry2, w_carry3;

Module_FrequencyDivider clock_generator (
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_100_Hz),
	.clk_out(w_clock)
);

Module_SyncCounter counter_cent (
	.qzt_clk(CLK_125M),
	.clk_in(w_clock),
	.limit(`lim),
	.out(wb_word1[3:0]),
	.carry(w_carry1)
);

Module_SyncCounter counter_dec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry1),
	.limit(`lim),
	.out(wb_word1[7:4]),
	.carry(w_carry2)
);

Module_SyncCounter counter_sec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry2),
	.limit(`lim),
	.out(wb_word2[3:0]),
	.carry(w_carry3)
);

Module_SyncCounter counter_decsec (
	.qzt_clk(CLK_125M),
	.clk_in(w_carry3),
	.limit(`lim),
	.out(wb_word2[7:4])
);

Module_Multiplexer multiplexer (
	.clk_in(CLK_125M),
	.switch(SW),
	.in1(wb_word1),
	.in2(wb_word2),
	.out(LED)
);

endmodule
