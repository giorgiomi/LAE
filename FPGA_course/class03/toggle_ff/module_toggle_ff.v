module Module_ToggleFF (qzt_clk, button, out);

input qzt_clk;
input button;

reg button_old;
reg [27:0] count;
reg startCount;

output reg out;

always @(posedge qzt_clk) begin
    if (!button_old && button) begin
        if (startCount) begin
            count <= 0; // this should prolong the duration
        end
        else begin
            out <= ~out;
            startCount <= 1;
        end
    end
    if (startCount) begin
        if (count >= 'd125000000 - 1) begin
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