module	Module_SyncCounter	(qzt_clk, clk_in, limit, out, carry, reset);

input qzt_clk, clk_in;
input reset;
input [7:0]	limit;

reg clk_in_old;

output reg [7:0] out;
output reg	carry;

always @(posedge qzt_clk) begin
    if (!clk_in_old && clk_in) begin
        if (out >= (limit - 8'b00000001)) begin
            out <= 0;
            carry <= 1;
        end else if (out == 0) begin
            out <= 1;
            carry <= 0;
        end else out <= out + 1;
    end
    else if (reset) begin
        out <= 0;
        carry <= 0;
    end
    clk_in_old <= clk_in;
end

endmodule