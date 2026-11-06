// ***** DELAYER ***** //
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


// ***** DIFFERENTIATOR ***** //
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


// ***** IMPROVED DIFFERENTIATOR ***** //
module Module_DifferentiatorImproved(clk_in, x, y, sampleFlag);

input clk_in;
input sampleFlag;
input signed [11:0] x;
output reg signed [11:0] y;

reg signed [11:0] x_old;
reg signed [11:0] x_old_old;

reg sampleFlag_old;

always @(posedge clk_in) begin
    if (!sampleFlag_old & sampleFlag) begin
        y <= ((x <<< 1) + x - (x_old <<< 2) + x_old_old) >>> 1; 
        x_old <= x;
        x_old_old <= x_old;
    end
    sampleFlag_old <= sampleFlag;
end

endmodule