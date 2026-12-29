`timescale 1ns/1ps

module counter_tb;

     reg  clk, rst, tick;
     reg [1:0] state;
     wire timer_done;
     wire [6:0] cnt_reg;
     



     count #(.GREEN_LIMIT(4), .YELLOW_LIMIT(6), .RED_LIMIT(8))
     dut(
        .clk(clk), 
        .rst(rst), 
        .tick(tick),
        .state(state),
        .timer_done(timer_done),
        .cnt_reg(cnt_reg)
        );

          // Clock: flip every 5 ns, so one full period is 10 ns (100 MHz).
  always #5 clk = ~clk;
  initial 
  begin
    $dumpfile("wave.vcd");             // save the waveform here
    $dumpvars(0, counter_tb);   // record all signals
     $monitor("t=%0t state=%b cnt=%0d timer_done=%b",  $time, state, cnt_reg, timer_done);

    // t = 0: start values. Reset is on, counting is off.
    // clk must start at 0, or ~clk stays unknown (x) forever.
    clk = 0; rst = 1; tick = 0; state = 2'b00;
    // t = 20: reset off, still IDLE
    #20 rst = 0;

    // We play the role of the FSM and change state by hand
    #20 tick = 1; state = 2'b01;   // t = 40:  GREEN
    #50 state = 2'b10; // t = 90:  YELLOW
    #20 state = 2'b11; // t = 110: RED
    #20 state = 2'b01; // t = 130: GREEN again

    #70
     $finish;  // t = 200
  end



endmodule