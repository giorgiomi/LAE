`define defaultHalfPeriod 30'b000000010111110101111000010000 // 6.25 10^6 --> 10 Hz
`define lim 8'b00001010

module downcounter99 (
		CLK_125M,

		LED);

input 		CLK_125M;

output [7:0]	LED;

wire		w_clock_1_Hz;
wire        carry;

Module_FrequencyDivider clock_1_Hz_generator (
						.clk_in(CLK_125M),
						.half_period(`defaultHalfPeriod),

						.clk_out(w_clock_1_Hz));

Module_Downcounter_8_bit counter_uni (
						.clk_in(w_clock_1_Hz),
						.limit(`lim),
                        .carry(w_carry),
						.out({4'b0000, LED[3:0]}));
                        

Module_Downcounter_8_bit counter_dec (
                        .clk_in(w_carry),
                        .limit(`lim),
                        .out({4'b0000, LED[7:4]}));

endmodule
