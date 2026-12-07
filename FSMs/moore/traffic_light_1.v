`timescale 1ns/1ps
module traffic_light_1(
    input clk,
    input rst,
    output reg [1:0] state,
    output reg [2:0] light
);

// State definitions
localparam RED    = 2'b00,
           GREEN  = 2'b01,
           YELLOW = 2'b10;

// Light output definitions
localparam RED_ON    = 3'b001,
           GREEN_ON  = 3'b010,
           YELLOW_ON = 3'b100;

// 1. Sequential block: State transitions
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= RED;
    else begin
        case(state)
            RED:    state <= GREEN;
            GREEN:  state <= YELLOW;
            YELLOW: state <= RED;
            default: state <= RED;
        endcase
    end
end

// 2. Combinational block: Moore outputs
always @(*) begin
    case(state)
        RED:    light = RED_ON;
        GREEN:  light = GREEN_ON;
        YELLOW: light = YELLOW_ON;
        default: light = RED_ON;
    endcase
end

endmodule