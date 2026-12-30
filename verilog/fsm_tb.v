`timescale 1ns/1ps

module fsm_tb;
  reg clk, rst, start, timer_done;
  wire [2:0] y;
  wire [1:0] state;

  traffik_fsm dut (
    .clk(clk),
    .rst(rst),
    .start(start),
    .timer_done(timer_done),
    .y(y),
    .state(state)
  );

  // Clock period: 10 ns
  always #5 clk = ~clk;

  initial begin
    $dumpfile("fsm.vcd");
    $dumpvars(0, fsm_tb);
    $monitor("t=%0t start=%b timer_done=%b state=%b y=%b",$time, start, timer_done, state, y);

    // t = 0: reset on, inputs off
    clk = 0; rst = 1; start = 0; timer_done = 0;

    // t = 20: reset off, should stay in IDLE
    #20 rst = 0;

    // t = 40: start for one clock cycle -> GREEN
    #20 start = 1;
    #10 start = 0;

    // We play the counter: one-cycle timer_done pulses
    #20 timer_done = 1;   // t = 70  -> YELLOW
    #10 timer_done = 0;
    #20 timer_done = 1;   // t = 100 -> RED
    #10 timer_done = 0;
    #20 timer_done = 1;   // t = 130 -> GREEN again
    #10 timer_done = 0;

    #40 $finish;          // t = 180
  end
endmodule