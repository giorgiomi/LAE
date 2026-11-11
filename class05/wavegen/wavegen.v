`define lim 32'b1000000000000

module wavegen	(	CLK_125M,
			SW, SW_SIGN,
			ADC_SDA1,ADC_SDA2,
			
			ADC_CSEL,ADC_SCLK,
			DAC_SDA1,DAC_SDA2,DAC_CSEL,DAC_SCLK);

input		CLK_125M;
input [2:0]	SW;
input 		SW_SIGN;
input		ADC_SDA1;
input		ADC_SDA2;

output ADC_CSEL;
output ADC_SCLK;
output DAC_SDA1;
output DAC_SDA2;
output DAC_CSEL;
output DAC_SCLK;

wire w_data_ready;
wire w_busy;
wire w_clk10k;
wire [31:0] wb_DAC;
wire [31:0]	wb_V1;
wire [31:0]	wb_V2;
wire [31:0]	wb_V1_rev;
wire [31:0]	wb_V1_triang;

assign wb_DAC = (SW_SIGN)? wb_V1 : wb_V1_triang; // decides between sawtooth and triangular


Module_FrequencyDivider	clk_10k (
	.clk_in(CLK_125M),
	.half_period(30'd6250), // from 125 MHz to 10 kHz
	.clk_out(w_clk10k)
);

Module_Counter_32_bit	sawtooth_counter	(	
				.clk_in(w_clk10k),
				.limit(`lim >> SW),

				.carry(w_sampling_trigger),
				.out(wb_V1)
);

Module_ReverseCounter_32_bit	sawtooth_revcounter	(	
				.clk_in(w_clk10k),
				.limit(`lim >> SW),

				//.carry(w_sampling_trigger),
				.out(wb_V1_rev)
);

Module_UpDownCounter_32_bit		triangle	(	
				.clk_in(w_clk10k),
				.limit(`lim >> SW),

				//.carry(w_sampling_trigger),
				.out(wb_V1_triang)
);

Driver_DAC driver_DAC_instance (
	.gclk(CLK_125M),
	.data_ch_1({~wb_DAC[11], wb_DAC[10:0]} + ((`lim >> 1) - (`lim >> (SW+1)))),
	.data_ch_2(wb_V1),
	.mode_ch_1({2'b00}),
	.mode_ch_2({2'b00}),
	.start_write(w_data_ready),
	.dac_sda1(DAC_SDA1),
	.dac_sda2(DAC_SDA2),
	.dac_csel(DAC_CSEL),
	.dac_sclk(DAC_SCLK),
	.busy(w_busy)
);

// ***** NOT USED ***** //
Driver_ADC driver_ADC_instance (
	.gclk(CLK_125M),
	.adc_sda1(ADC_SDA1),
	.adc_sda2(ADC_SDA2),
	.start_read(w_sampling_trigger),
	.adc_csel(ADC_CSEL),
	.adc_sclk(ADC_SCLK),
	//.data_ch_1(wb_V1),
	//.data_ch_2(wb_V2),
	.data_ready(w_data_ready)
);

endmodule
