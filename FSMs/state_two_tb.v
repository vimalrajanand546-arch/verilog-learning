`timescale 1ns/1ps
module state_two_tb;
    reg state, x;
    wire y;
    integer i;
  state_two dut(
     .x(x),
     .state(state),
     .y(y)
  );

initial begin
       $dumpfile("state_two.vcd");
       $dumpvars(0,state_two_tb);
       {state,x} = 2'b00;
       for(i = 0; i < 4 ; i = i+1) begin
            {state,x} = i;
            #10;
       end
       $finish;

 end
endmodule