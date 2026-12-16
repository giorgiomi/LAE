`define		boundaryCondition			24'b010000000000000000000000 // 5V amplitude

module main	(	
	input CLK_125M,
	input BTN,

	output DAC_SDA1, 
	output DAC_SDA2, 
	output DAC_CSEL, 
	output DAC_SCLK,

	input ADC_SDA1, 
	input ADC_SDA2, 
	output ADC_CSEL, 
	output ADC_SCLK
);

wire w_sampling_trigger, w_data_ready;
wire w_clock, w_boundary_conditions;
wire signed [23:0] wb_V1;
wire signed [23:0] wb_V2;
wire signed [11:0] wb_ADC1;
wire signed [11:0] wb_ADC2;

// Clocks: 1 MHz for sampling, 10 kHz for the oscillator
Module_Counter_32_bit sampling_trigger_generator (	
	.clk_in(CLK_125M),
	.limit(32'd125),  	// 125 MHz / 125 = 1 MHz
	.carry(w_sampling_trigger)
);

Module_Counter_8_bit oscillatorClock (	
	.clk_in(w_sampling_trigger),
	.limit(8'd100),		// 1 MHz / 100 = 10 kHz
	.carry(w_clock)
);

Module_Counter_8_bit BCClock (	
	.clk_in(w_clock),
	.limit(8'd100),		// 1 MHz / 100 = 10 kHz
	.carry(w_boundary_conditions)
);

// DAC driver
Driver_DAC driver_DAC_instance (
	.gclk(CLK_125M),
	.data_ch_1(wb_V1[23:12]), // damped oscillator on CH1
	.data_ch_2(wb_V2[23:12]), // Van der Pol oscillator on CH2
	.mode_ch_1({2'b00}),
	.mode_ch_2({2'b00}),
	.start_write(w_sampling_trigger),
	.dac_sda1(DAC_SDA1),
	.dac_sda2(DAC_SDA2),
	.dac_csel(DAC_CSEL),
	.dac_sclk(DAC_SCLK)
);

Driver_ADC driver_ADC_instance (
	.gclk(CLK_125M),
	.adc_sda1(ADC_SDA1),
	.adc_sda2(ADC_SDA2),
	.start_read(w_sampling_trigger),
	.adc_csel(ADC_CSEL),
	.adc_sclk(ADC_SCLK),
	.data_ch_1(wb_ADC1),
	.data_ch_2(wb_ADC2),
	.data_ready(w_data_ready)
);

// Damped oscillator at 100 Hz, 0.8s decay time
Module_DampedOscillator	DO (	
	.qzt_clk(CLK_125M),
	.clk_in(w_clock),
	.loadBC(BTN),
	.BC(`boundaryCondition),

	.wave(wb_V1)
);

// Van der Pol oscillator, following target amplitude given by channel 1 of the ADC
Module_VanDerPolOscillator VDPO (
	.qzt_clk(CLK_125M),
	.clk_in(w_clock),
	.loadBC(w_boundary_conditions), // load at 100 Hz
	.BC({wb_ADC1, 12'd0}), // the idea is to load the boundary conditions at the target value
	.Vref({wb_ADC1, 12'd0}),

	.wave(wb_V2)
);



endmodule
