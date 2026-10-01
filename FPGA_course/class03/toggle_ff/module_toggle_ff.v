module Module_ToggleFF (qzt_clk, clk_count, button, out);

input qzt_clk;
input clk_count;
input button;

reg clk_count_old;

reg button_old;
reg [7:0] count;
reg startCount;

output reg out;

always @(posedge qzt_clk) begin
    if (!button_old && button) begin
        out <= ~out;
        startCount <= 1;
    end
    if (startCount && (!clk_count_old && clk_count)) begin
        if (count >= 'd99) begin
            count <= 0;
            startCount <= 0;
            out <= ~out;
        end 
        else
            count <= count + 1;
    end
    clk_count_old <= clk_count;
    button_old <= button;
end

endmodule