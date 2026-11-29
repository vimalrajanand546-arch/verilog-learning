`timescale 1ns/1ps
module sync_counter(
    input clk,
    input rst,
    output reg [3:0] count
);

    always @(negedge clk or negedge rst) begin

        if (!rst)
            count <= 4'b0000;

        else begin
            count[0] <= ~count[0];

            count[1] <= count[1] ^ count[0];

            count[2] <= count[2] ^ (count[1] & count[0]);

            count[3] <= count[3] ^ (count[2] & count[1] & count[0]);
        end

    end

endmodule
