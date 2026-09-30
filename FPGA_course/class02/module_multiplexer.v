module Module_Multiplexer (clk_in, switch, in1, in2, in3, in4, out);

input clk_in;
input switch;
input [7:0] in1, in2, in3, in4;

output reg [7:0] out;

always @(posedge clk_in) begin
    if (switch == 1) begin
        out <= {in2[3:0], in1[3:0]};
    end else if (switch == 0) begin
        out <= {in4[3:0], in3[3:0]};
    end
end

endmodule