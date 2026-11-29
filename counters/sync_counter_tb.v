
`timescale 1ns/1ps

module sync_counter_tb;

    reg clk;
    reg rst;
    wire [3:0] count;

    integer i;

    // DUT instantiation
    sync_counter DUT (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        rst = 1'b1;

        #2 rst = 1'b0;
        #2 rst = 1'b1;

        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            #1;
            $display("Time=%0t | Count=%b", $time, count);
        end

        #10;
        $finish;

    end

    // Waveform generation
    initial begin
        $dumpfile("sync_counter.vcd");
        $dumpvars(0, sync_counter_tb);
    end

endmodule
