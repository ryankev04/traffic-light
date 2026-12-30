`timescale 1ns/1ps

module traffik_fsm (
    input clk, rst, start,
    input timer_done,
    output [2:0] y,        // {red, yellow, green}
    output [1:0] state     // to the counter
);

    localparam IDLE = 2'b00, GREEN = 2'b01, YELLOW = 2'b10, RED = 2'b11;

    reg [1:0] cur_state, next_state;

    // 1. State register
    always @(posedge clk) begin
        if (rst)
            cur_state <= IDLE;
        else
            cur_state <= next_state;
    end

    // 2. Next-state logic
    always @(*) begin
        next_state = cur_state;   
        case (cur_state)
            IDLE:    if (start) next_state = GREEN;
            GREEN:   if (timer_done) next_state = YELLOW;
            YELLOW:  if (timer_done) next_state = RED;
            RED:     if (timer_done) next_state = GREEN;
            default: next_state = IDLE;
        endcase
    end

    // 3. Outputs (Moore: only depend on the state)
    assign y[2]  = (cur_state == RED);
    assign y[1]  = (cur_state == YELLOW);
    assign y[0]  = (cur_state == GREEN);
    assign state = cur_state;

endmodule