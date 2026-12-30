`timescale 1ns/1ps

module top_tb;
  reg clk, rst, start;
  wire [2:0] y;

  // Small numbers, so one round is 450 ns instead of 90 s
  top #(
    .MAX_CNT(4),
    .GREEN_LIMIT(4),
    .YELLOW_LIMIT(6),
    .RED_LIMIT(8)
  ) dut (
    .clk(clk),
    .rst(rst),
    .start(start),
    .y(y)
  );

  // Clock period: 10 ns
  always #5 clk = ~clk;

  initial begin
    $dumpfile("top.vcd");
    $dumpvars(0, top_tb);
    // dut.state looks at the wire "state" inside top
    $monitor("t=%0t state=%b y=%b", $time, dut.state, y);

    // t = 0: reset on
    clk = 0; rst = 1; start = 0;

    // t = 20: reset off, should wait in IDLE
    #20 rst = 0;

    // t = 40: press start for one clock cycle
    #20 start = 1;
    #10 start = 0;

    // The traffic light now runs by itself for two rounds
    #1000 $finish;
  end
endmodule