`timescale 1ns/1ps
module comp_4bit_tb;
  reg [3:0]a;
  reg [3:0]b;
  wire a_eq_b, a_gt_b , a_lt_b;
  integer i,j;
 comp_4bit dut (
    .a(a),
    .b(b),
    .a_eq_b(a_eq_b),
    .a_gt_b(a_gt_b),
    .a_lt_b(a_lt_b)
 );
 initial begin
    $dumpfile("comp_4bit.vcd");
    $dumpvars(0,comp_4bit_tb);
    a=4'b0000;
    b=4'b0000;
    for(i = 0 ; i < 16 ; i = i+1) begin
        a=i;
        for(j = 0 ; j < 16 ; j = j+1) begin
            b=j;
            #10;

                $display("A=%d B=%d | EQ=%b GT=%b LT=%b",
                          a, b, a_eq_b, a_gt_b, a_lt_b);
        end

    end
    $finish;
end
endmodule