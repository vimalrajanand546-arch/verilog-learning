`timescale 1ns/1ps
module seq_dec(
    input clk,
    input rst,
    input bit_in,
    output reg detected
);

reg [1:0] state, next_state;

// State definitions
localparam S0 = 2'b00,
           S1 = 2'b01,
           S2 = 2'b10;

// State memory
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= S0;
    else
        state <= next_state;
end

// Next-state and output logic
always @(*) begin

    next_state = state;
    detected = 0;

    case(state)

        S0: begin
            if (bit_in == 1'b1)
                next_state = S1;
            else
                next_state = S0;
        end

        S1: begin
            if (bit_in == 1'b0)
                next_state = S2;
            else
                next_state = S1;
        end

        S2: begin
            if (bit_in == 1'b1) begin
                next_state = S1;
                detected = 1;
            end
            else begin
                next_state = S0;
            end
        end

        default: begin
            next_state = S0;
        end

    endcase
end

endmodule
