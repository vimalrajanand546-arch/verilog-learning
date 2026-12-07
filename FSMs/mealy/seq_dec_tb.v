
module seq_dec_tb;

reg clk, rst, bit_in;
wire detected;

// Instantiate DUT
seq_dec uut(
    .clk(clk),
    .rst(rst),
    .bit_in(bit_in),
    .detected(detected)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Apply inputs
initial begin
    $dumpfile("seq_dec.vcd");
    $dumpvars(0, seq_dec_tb);

    $monitor("Time=%0t | Input=%b | Detected=%b",
              $time, bit_in, detected);

    rst = 1;
    bit_in = 0;

    #12;
    rst = 0;

    // Input sequence: 1 1 0 1
    @(negedge clk); bit_in = 1;
    @(negedge clk); bit_in = 1;
    @(negedge clk); bit_in = 0;
    @(negedge clk); bit_in = 1;

    #10;
    $finish;
end

endmodule
