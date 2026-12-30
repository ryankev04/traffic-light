`timescale 1ns/1ps

module top #(
    parameter MAX_CNT      = 999999,   // 1 s at 1 MHz
    parameter GREEN_LIMIT  = 49,
    parameter YELLOW_LIMIT = 69,
    parameter RED_LIMIT    = 89
)

(
    input  clk, rst, start,
    output [2:0] y  // {red, yellow, green}
);
  // Wires between the blocks
    wire tick;  // tick generator -> counter
    wire timer_done;   // counter -> FSM
    wire [1:0] state;  // FSM -> counter and enable

 // Count in every state except IDLE
    wire en;
    assign en = (state != 2'b00);

    tick_gen #(.max_cnt(MAX_CNT)) u_tick (
        .clk(clk),
        .rst(rst),
        .en(en),
        .tick(tick),
        .tick_cnt()          // not used here
    );

    count #(
        .GREEN_LIMIT(GREEN_LIMIT),
        .YELLOW_LIMIT(YELLOW_LIMIT),
        .RED_LIMIT(RED_LIMIT)
    ) 
    u_count (
        .clk(clk),
        .rst(rst),
        .tick(tick),
        .state(state),
        .timer_done(timer_done),
        .cnt_reg()           // not used here
    );
        traffik_fsm u_fsm (
        .clk(clk),
        .rst(rst),
        .start(start),
        .timer_done(timer_done),
        .y(y),
        .state(state)
    );

endmodule