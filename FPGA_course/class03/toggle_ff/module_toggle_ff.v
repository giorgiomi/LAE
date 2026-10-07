//TEST BEFORE COMMITTING

module Module_ToggleFF (qzt_clk, button, out);

input qzt_clk;
input button;

reg button_old;
reg [27:0] count;
reg startCount;

output reg out;

always @(posedge qzt_clk) begin
    if (!button_old && button) begin
        out <= ~out;
        startCount <= 1;
    end
    if (startCount) begin
        if (!button_old && button)
            count <= 0; // this makes sure that if I press the button again, it prolongs the duration. 
        else if (count >= 'd125000000 - 1) begin
            count <= 0;
            startCount <= 0;
            out <= ~out;
        end 
        else
            count <= count + 1;
    end
    button_old <= button;
end

endmodule