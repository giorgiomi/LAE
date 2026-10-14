module Module_Latch (clk_in, enable, in, out);

input clk_in;
input enable;
input [7:0] in;
output reg [7:0] out;

always @(posedge clk_in) begin
    if (!enable) out <= in;
end
    
endmodule