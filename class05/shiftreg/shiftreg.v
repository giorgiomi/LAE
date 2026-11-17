module shiftreg(
    input CLK_125M,
    input SW,
    input PUSHBUTTON,
    output [7:0] LED
);

wire w_clk_1_Hz;
wire w_monostable_pushbutton;

Module_FrequencyDivider clk_1_Hz (
    .clk_in(CLK_125M),
    .half_period(30'd62500000), //62 500 000
    .clk_out(w_clk_1_Hz)
);

// Module_Monostable mono_button (
//     .clk_in(qzt_clk),
//     .monostable_input(PUSHBUTTON),
//     .monostable_output(w_monostable_pushbutton)
// );

Module_ShiftRegister_8bit shift_reg (
    .qzt_clk(CLK_125M),
    .clk_in(w_clk_1_Hz),
    .closed_loop_flag(SW),
    .in(PUSHBUTTON),
    .out(LED)
);

endmodule