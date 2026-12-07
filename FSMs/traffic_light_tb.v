`timescale 1ns/1ps
module traffic_light_tb;
     reg clk,rst;
     wire [1:0]state;

   traffic_light dut(
       .clk(clk),
       .rst(rst),
       .state(state)
   );

initial begin
    clk = 0;
    forever begin
        #5 clk = ~clk;
    end
end

initial begin
       $dumpfile("traffic_light.vcd");
       $dumpvars(0,traffic_light_tb);
       rst=1;
       #10;
       rst=0;
       #10;

       #10;
       #10;
       #10;
       $finish;
       
end
initial begin 
    $monitor("time =%0t | rst = %b | state = %b",$time, rst,state);
end
endmodule