`timescale 1ns/1ps
module traffic_light_tb_1;

reg clk, rst;
wire [1:0] state;
wire [2:0] light;

// Instantiate the FSM
traffic_light_1 uut(
    .clk(clk),
    .rst(rst),
    .state(state),
    .light(light)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin
    $dumpfile("traffic_light_1.vcd");
    $dumpvars(0, traffic_light_tb_1);

    $monitor("Time=%0t | State=%b | Light=%b",
              $time, state, light);

    rst = 1;
    #12;
    rst = 0;

    #50;
    $finish;
end

endmodule