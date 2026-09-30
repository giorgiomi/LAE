`define	defaultHalfPeriod 30'd62500000
`define	halfPeriod_100_Hz 30'd625000
`define lim 8'd10

module simpleChronometer(CLK_125M, SW, LED);

input CLK_125M;
input SW;
output [7:0] LED;

wire w_clock;
wire w_carry1, w_carry2, w_carry3;

Module_FrequencyDivider clock_generator (
	.clk_in(CLK_125M),
	.half_period(`defaultHalfPeriod),
	.clk_out(w_clock)
);

Module_Counter_8_bit counter_cent (
	.clk_in(w_clock),
	.limit(`lim),
	.out({4'b000, LED[3:0]}),
	.carry(w_carry1)
);

Module_Counter_8_bit counter_dec (
	.clk_in(w_carry1),
	.limit(`lim),
	.out({4'b000, LED[7:4]}),
	.carry(w_carry2)
);

// Module_Counter_8_bit counter_sec (
// 	.clk_in(w_carry2),
// 	.limit(`lim),
// 	.out({4'b000, LED[3:0]}),
// 	.carry(w_carry3)
// );

// Module_Counter_8_bit counter_decsec (
// 	.clk_in(w_carry3),
// 	.limit(`lim),
// 	.out({4'b000, LED[7:4]})
// );



endmodule
