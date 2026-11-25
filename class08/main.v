module main	(	CLK_125M,
				SW,
				ADC_SDA1,ADC_SDA2,

				ADC_CSEL,ADC_SCLK,
				DAC_SDA1,DAC_SDA2,DAC_CSEL,DAC_SCLK);

input		CLK_125M;
input	[3:0]	SW;
input		ADC_SDA1;
input		ADC_SDA2;

output 		ADC_CSEL;
output 		ADC_SCLK;
output 		DAC_SDA1;
output 		DAC_SDA2;
output 		DAC_CSEL;
output 		DAC_SCLK;

wire [11:0]	wb_V1;
wire [11:0]	wb_V2;
wire [23:0] wb_V1_interpolated;

wire [7:0] wb_j;

wire 		w_sampling;
wire        w_update;
wire 		w_data_ready;

Module_Counter_32_bit update_trigger_generator (	
    .clk_in(CLK_125M),
	.limit(32'd1250), // 125 MHz / 1250 = 100 kHz

	.carry(w_update)
);

Module_SynchroCounter_8_bit_SR ramp (
    .qzt_clk(CLK_125M),
    .clk_in(w_update),
    .limit(8'd16), // divides 100 kHz by 16, yielding 6.25 kHz

    .out(wb_j),
    .carry(w_sampling)
);

// Module_Counter_32_bit sampling_trigger_generator (	
//     .clk_in(CLK_125M),
// 	.limit(32'd20000), // 125 MHz / 20000 = 6.25 kHz

//     .carry(w_sampling)
// );

Module_Interpolator interpolator (
    .qzt_clk(CLK_125M),
    .clk_in(w_update),
    .clk_sample(w_sampling),
    .j(wb_j[3:0]),

    .x({wb_V1[11:0], 12'd0}),
    .y(wb_V1_interpolated)
);

Driver_DAC driver_DAC_instance (
    .gclk(CLK_125M),
    .data_ch_1(wb_V1),
    .data_ch_2(wb_V1_interpolated[23:12]),
    .mode_ch_1({2'b00}),
    .mode_ch_2({2'b00}),
    .start_write(w_update),
    .dac_sda1(DAC_SDA1),
    .dac_sda2(DAC_SDA2),
    .dac_csel(DAC_CSEL),
    .dac_sclk(DAC_SCLK)
);

Driver_ADC driver_ADC_instance (
    .gclk(CLK_125M),
    .adc_sda1(ADC_SDA1),
    .adc_sda2(ADC_SDA2),
    .start_read(w_sampling),
    .adc_csel(ADC_CSEL),
    .adc_sclk(ADC_SCLK),
    .data_ch_1(wb_V1),
    .data_ch_2(wb_V2),
    .data_ready(w_data_ready)
);


endmodule
