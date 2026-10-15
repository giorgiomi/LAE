module Module_Stop (clk_in, button, in, out);

input clk_in;
input button;
input [7:0] in;

reg flag;

// reg [7:0] stored_val;

output reg [7:0] out;

always @(posedge clk_in) begin
    if button begin
        out <= 0;
    end 
    else
        out <= in;
        flag <= 1;
end

endmodule