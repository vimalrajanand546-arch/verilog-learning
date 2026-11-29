`timescale 1ns/1ps

module piso(
    input [3:0] a,
    input rst, clk, mode,
    output reg [3:0] b
);

always @(negedge clk) begin

    if(!rst) begin
        b <= 4'b0000;
    end

    else if(mode == 0) begin
        b <= a;
    end

    else if(mode == 1) begin
        b <= {b[2:0],1'b0};
    end

end

endmodule
