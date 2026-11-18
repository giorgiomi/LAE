module noisegen(
    input CLK_125M,
    // input SW,
    // input PUSHBUTTON,
    output [7:0] LED,
    input		ADC_SDA1,
    input		ADC_SDA2,
    output ADC_CSEL,
    output ADC_SCLK,
    output DAC_SDA1,
    output DAC_SDA2,
    output DAC_CSEL,
    output DAC_SCLK
);

wire w_clk_10_kHz;
wire [11:0] wb_rnd;

wire w_data_ready, w_busy;

assign LED[0] = wb_rnd[0];

Module_FrequencyDivider clk_10_kHz (
    .clk_in(CLK_125M),
    .half_period(30'd6250),
    .clk_out(w_clk_10_kHz)
);

Module_ShiftRegister_31bit shift_reg (
    .qzt_clk(CLK_125M),
    .clk_in(w_clk_10_kHz),
    .out(wb_rnd)
);

Driver_DAC driver_DAC_instance (
	.gclk(CLK_125M),
	.data_ch_1({~wb_rnd[11], wb_rnd[10:0]}),
	.data_ch_2({~wb_rnd[11], wb_rnd[10:0]}),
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
	.start_read(w_clk_10_kHz),
	.adc_csel(ADC_CSEL),
	.adc_sclk(ADC_SCLK),
	//.data_ch_1(wb_V1),
	//.data_ch_2(wb_V2),
	.data_ready(w_data_ready)
);

endmodule