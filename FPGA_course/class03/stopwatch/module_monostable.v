module Module_Monostable (qzt_clk, button, N, out); //at button, counts for 100 ms

input qzt_clk;
input button;
input [27:0] N;
output reg out;

reg button_old;
reg [27:0] count;

always @(posedge qzt_clk) begin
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