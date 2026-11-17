module Module_ShiftRegister_8bit (
    input qzt_clk,
    input clk_in,
    input closed_loop_flag,
    input in,

    output reg [7:0] out
);

reg clk_in_old;

always @(posedge qzt_clk) begin
    if (!clk_in_old & clk_in) begin
        out <= {out[6:0], (closed_loop_flag)? (out[7] | in) : in};
    end
    clk_in_old <= clk_in;
end


endmodule