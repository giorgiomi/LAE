`define defaultHalfPeriod 30'b000011101110011010110010100000 // 62.5 10^6

module simpleCounter (
		CLK_125M,

		LED);

input 		CLK_125M;

output [7:0]	LED;

wire		w_clock_1_Hz;

Module_FrequencyDivider clock_1_Hz_generator (
						.clk_in(CLK_125M),
						.half_period(`defaultHalfPeriod),

						.clk_out(w_clock_1_Hz));

Module_Counter_8_bit counter (
						.clk_in(w_clock_1_Hz),
						.limit(8'b00000000),

						.out(LED));

endmodule
