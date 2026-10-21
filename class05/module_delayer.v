module Module_Delayer(clk_in, x, y, sampleFlag);

input clk_in;
input sampleFlag;
input signed [11:0] x;
output reg signed [11:0] y;

reg sampleFlag_old;

always @(posedge clk_in) begin
    if (!sampleFlag_old & sampleFlag) begin
        y <= x;
    end
    sampleFlag_old <= sampleFlag;
end

endmodule


module Module_Differentiator(clk_in, x, y, sampleFlag);

input clk_in;
input sampleFlag;
input signed [11:0] x;
output reg signed [11:0] y;

reg signed [11:0] x_old;

reg sampleFlag_old;

always @(posedge clk_in) begin
    if (!sampleFlag_old & sampleFlag) begin
        y <= x - x_old;
        x_old <= x;
    end
    sampleFlag_old <= sampleFlag;
end

endmodule