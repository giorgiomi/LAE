module Module_ShiftRegister_31bit (
    input qzt_clk,
    input clk_in,
    
    output reg [11:0] out
);

reg [30:0] sr;
reg clk_in_old;

always @(posedge qzt_clk) begin
    if (!clk_in_old & clk_in) begin
        sr <= {sr[29:0], ~(sr[30] ^ sr[2])};
        out <= {sr[19], sr[20], sr[16], sr[2], sr[25], sr[9], sr[1], sr[7], sr[26], sr[6], sr[17], sr[4]};
    end
    clk_in_old <= clk_in;
end


endmodule