//test bench for the asynchronous counter
`timescale 1ns/1ps

module counter_4bit_tb;

    reg clk;
    reg rst;
    wire [3:0] count;

    integer i;

    // dut instantiation
    counter_4bit DUT (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // Clock 
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // test sequence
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

    // generation of waveform, can be viewed through GTKWAVE 
    initial begin
        $dumpfile("counter_4bit.vcd");
        $dumpvars(0, counter_4bit_tb);
    end

endmodule
