module Module_PWM	(	
	input qzt_clk,
	input clk_sample,
    input clk_duty,
    input signed [11:0] in,

    output reg signed [11:0] out
);

reg clk_sample_old;
reg clk_duty_old;
reg [9:0] n_lim;

reg [9:0] counter;
reg countFlag;

always @(posedge qzt_clk) begin
    if (!clk_sample_old & clk_sample) begin
        n_lim <= 10'd512 + (in >>> 2);

        if (!clk_duty_old & clk_duty) begin
            countFlag <= 1;
        end else begin
            if (countFlag) begin
                if (counter >= (n_lim-1)) begin
                    counter <= 0;
                    countFlag <= 0;
                    out <= 0;
                end else begin
                    counter <= counter + 1;
                    out <= 12'd1024;
                end
            end
        end
        clk_duty_old <= clk_duty;
    end
    clk_sample_old <= clk_sample;
end

endmodule

module Module_LowPassFilter	(	
	input 						qzt_clk,
	input 						clk_in,
	input 				[3:0] 	k,
	input signed 		[19:0] 	Vin,

	output reg signed	[19:0]	Vout
);

//reg	signed 		[19:0]	Vout_old;
reg		clk_in_old;


always @(posedge qzt_clk) begin
	if (!clk_in_old & clk_in) begin
		Vout <= Vout - (Vout >>> k) + (Vin >>> k); // 1st order
	end
	clk_in_old <= clk_in;
end

endmodule
