module Module_ShiftRegister_8bit (
    input qzt_clk,
    input clk_in,
    input closed_loop_flag,
    input in,

    output [7:0] out
);

reg in_old, clk_in_old;
reg in_flag;

// CLOSED-LOOP OPTION
wire w_in_ff_0;
assign w_in_ff_0 = (closed_loop_flag)? (out[7] | in_flag) : in_flag;

always @(posedge qzt_clk) begin
    if (!in_old & in) in_flag <= 1;
    else if (clk_in_old & !clk_in) in_flag <= 0;

    in_old <= in;
    clk_in_old <= clk_in;
end

// FLIP-FLOPS
Module_D_type_FF_SR_Synchro ff_0 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(w_in_ff_0),
    .Q(out[0])
);

Module_D_type_FF_SR_Synchro ff_1 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[0]),
    .Q(out[1])
);

Module_D_type_FF_SR_Synchro ff_2 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[1]),
    .Q(out[2])
);

Module_D_type_FF_SR_Synchro ff_3 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[2]),
    .Q(out[3])
);

Module_D_type_FF_SR_Synchro ff_4 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[3]),
    .Q(out[4])
);

Module_D_type_FF_SR_Synchro ff_5 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[4]),
    .Q(out[5])
);

Module_D_type_FF_SR_Synchro ff_6 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[5]),
    .Q(out[6])
);

Module_D_type_FF_SR_Synchro ff_7 (
    .qzt_clk(qzt_clk),
    .clk_in(clk_in),
    .D(out[6]),
    .Q(out[7])
);



endmodule