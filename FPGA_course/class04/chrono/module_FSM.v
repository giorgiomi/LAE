module Module_Finite_State_Machine(qzt_clk, input_SS, input_LR, state, reset);

input qzt_clk;
input input_SS;
input input_LR;

output reg [2:0] state;
output reg reset;

reg input_SS_old, input_LR_old;

always @(posedge qzt_clk) begin
    case (state)
        3'd0: begin
            if (!input_SS_old && input_SS) state <= 3'd2;
            else reset <= 0;
        end
        3'd1: begin
            if (!input_SS_old && input_SS) state <= 3'd2;
            else if (!input_LR_old && input_LR) begin
                state <= 3'd0;
                reset <= 1;
            end
        end
        3'd2: begin
            if (!input_SS_old && input_SS) state <= 3'd1;
            else if (!input_LR_old && input_LR) state <= 3'd3;
        end
        3'd3: begin
            if (!input_SS_old && input_SS) state <= 3'd4;
            else if (!input_LR_old && input_LR) state <= 3'd2;
        end
        4'd4: begin
            if (!input_SS_old && input_SS) state <= 3'd3;
            else if (!input_LR_old && input_LR) state <= 3'd1;
        end 
    endcase

    input_SS_old <= input_SS;
    input_LR_old <= input_LR;
end

endmodule