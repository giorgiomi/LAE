//TEST BEFORE COMMITTING

module Module_ToggleFF (qzt_clk, button, out);

input qzt_clk;
input button;
output reg out;

reg button_old;


always @(posedge qzt_clk) begin
    if (!button_old && button) begin
        out <= ~out;
    end
    button_old <= button;
end

endmodule