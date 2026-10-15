module Module_Monostable (clk_in, button, N, out);

input clk_in;
input button;
input [27:0] N;
output reg out;

reg button_old;
reg [27:0] count;

always @(posedge clk_in) begin
    if (!button_old && button) begin
        out <= 1;
        count <= 0;
    end
    else if (count >= N - 1) begin
        count <= 0;
        out <= 0;
    end
    else 
        count <= count + 1;
    button_old <= button;
end

endmodule