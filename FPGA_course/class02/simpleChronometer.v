`define	defaultHalfPeriod 30'd6250000
`define	halfPeriod_100_Hz 30'd625000
`define lim 8'd10

module simpleChronometer(CLK_125M, SW, LED);

input CLK_125M;
input SW;
output [7:0] LED;

wire [7:0] wb_c1, wb_c2, wb_c3, wb_c4;

wire w_clock;
wire w_carry1, w_carry2, w_carry3;

Module_FrequencyDivider clock_generator (
	.clk_in(CLK_125M),
	.half_period(`halfPeriod_100_Hz),
	.clk_out(w_clock)
);

Module_Counter_8_bit counter_cent (
	.clk_in(w_clock),
	.limit(`lim),
	.out(wb_c1),
	.carry(w_carry1)
);

Module_Counter_8_bit counter_dec (
	.clk_in(w_carry1),
	.limit(`lim),
	.out(wb_c2),
	.carry(w_carry2)
);

Module_Counter_8_bit counter_sec (
	.clk_in(w_carry2),
	.limit(`lim),
	.out(wb_c3),
	.carry(w_carry3)
);

Module_Counter_8_bit counter_decsec (
	.clk_in(w_carry3),
	.limit(`lim),
	.out(wb_c4)
);

Module_Multiplexer multiplexer (
	.clk_in(CLK_125M),
	.switch(SW),
	.in1(wb_c1),
	.in2(wb_c2),
	.in3(wb_c3),
	.in4(wb_c4),
	.out(LED)
);

endmodule
