`timescale 1ns/1ps
module traffic_light(
    input clk,
    input rst,
    output reg [1:0] state
    
);
parameter idle = 2'b00,
          start = 2'b01,
          done = 2'b10;
always @(posedge clk or posedge rst)begin
    if(rst) begin
        state <= idle;
    end
    else begin
        case(state) 
           idle:
              state<=start;
           start:
              state<=done;
           done:
               state<=idle;
           default:
              state<=idle;

        endcase
    end
end
            
endmodule