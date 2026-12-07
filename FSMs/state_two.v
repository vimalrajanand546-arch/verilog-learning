`timescale 1ns/1ps
module state_two(
    input x,
    input state,
    output reg y
);
always @(*) begin
   if(state == x) begin  // y = state ^ x; the same can be 
                         // implemented by dataflow modeling.
      y = 1'b0;
   end
   else begin
      y = 1'b1;
   end


end
endmodule