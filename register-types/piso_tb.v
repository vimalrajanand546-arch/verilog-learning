`timescale 1ns/1ps
module piso_tb;
 reg [3:0]a;
 reg clk,rst,mode;
 wire [3:0]b;
 integer i;
 integer j;
 piso dut (
    .a(a),
    .b(b),
    .clk(clk),
    .rst(rst),
    .mode(mode)
 );
 initial begin
    clk =0;
    forever #5 clk = ~clk;
 end
  
 initial begin
     
      $dumpfile("piso.vcd");
      $dumpvars(0,piso_tb);
        rst = 0;
    mode = 0;
    a = 0;
    #10;
    rst = 1;

    for(i = 0; i < 16; i = i + 1) begin

        // the inputs are loaded in parallel , when mode is 0;
        mode = 0;
        a = i;
        #10;

        // shifted four times by 0 , for serial out;
        mode = 1;

        for(j = 0; j < 4; j = j + 1) begin
            #10;
        end

    end
    $finish;

end
endmodule
