// Time unit is 1 ns, precision is 1 ps. So #5 means "wait 5 ns".
`timescale 1ns/1ps

// A testbench has no ports, because nothing is outside it.
module tick_generator_tb;

  // Inputs to the module under test. They are "reg" because
  // we give them values inside always/initial blocks.
  reg clk, rst, en;

  // Outputs from the module under test. They are "wire" because
  // the module drives them, and we only watch.
  wire tick;
  wire [19:0] tick_cnt;

  // Make one copy of tick_gen, called "dut" (device under test).
  // #(.max_cnt(4)) replaces 999999 with 4, for a short simulation.
  // .clk(clk) means: port "clk" connects to our signal "clk".
  tick_gen #(.max_cnt(4)) 
  dut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .tick(tick),
    .tick_cnt(tick_cnt)
  );

  // Clock: flip every 5 ns, so one full period is 10 ns (100 MHz).
  always #5 clk = ~clk;

  // Runs once, from top to bottom. This is the test itself.
  initial begin
    $dumpfile("wave.vcd");             // save the waveform here
    $dumpvars(0, tick_generator_tb);   // record all signals

    // t = 0: start values. Reset is on, counting is off.
    // clk must start at 0, or ~clk stays unknown (x) forever.
    clk = 0; rst = 1; en = 0;

    // t = 20: release reset. en = 0, so tick_cnt stays at 0.
    #20 rst = 0;

    // t = 40: start. Expect 1, 2, 3, 4, 0, 1, ...
    // tick should be 1 only while tick_cnt is 4.
    #20 en = 1;

    // t = 260: stop while tick_cnt is 2.
    // It should be 0 after the next clock edge (t = 265).
    #220 en = 0;

    // t = 310: end. Without $finish, the clock runs forever.
    #50 $finish;
  end

endmodule