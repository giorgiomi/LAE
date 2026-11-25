// ***** INTERPOLATOR ***** //
module Module_Interpolator(qzt_clk, clk_in, clk_sample, x, y, j);

input qzt_clk;
input clk_in;
input clk_sample;
input signed [23:0] x;
output reg signed [23:0] y;
input [3:0] j;

reg clk_in_old;
reg clk_sample_old;
reg signed [23:0] x_old;
reg signed [23:0] diff;

always @(posedge qzt_clk) begin
    if (!clk_in_old & clk_in) begin
        if (!clk_sample_old & clk_sample) begin
            diff <= (x - x_old) >>> 4;
            y <= x_old;
            x_old <= x;
        end else begin
            y <= y + diff;
        end
        clk_sample_old <= clk_sample;
    end
    clk_in_old <= clk_in;
end

endmodule