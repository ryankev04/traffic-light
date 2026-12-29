`timescale 1ns/1ps

module count #(
    parameter GREEN_LIMIT  = 49,
    parameter YELLOW_LIMIT = 69,
    parameter RED_LIMIT    = 89
)
(
    input  wire  clk, rst, tick,
    input  wire [1:0] state,
    output wire timer_done,
    output reg  [6:0] cnt_reg
);

    localparam IDLE = 2'b00, GREEN = 2'b01, YELLOW = 2'b10, RED = 2'b11;

    reg [6:0] limit;

    // 1. Limit mux
    always @(*) begin
        case (state)
            GREEN: limit = GREEN_LIMIT;
            YELLOW: limit = YELLOW_LIMIT;
            RED: limit = RED_LIMIT;
            default: limit = 7'd0;
        endcase
    end

    // 2. Comparator and AND
    assign timer_done = (cnt_reg == limit) && tick;

    // 3. Register
    always @(posedge clk) begin
        if (rst)
            cnt_reg <= 7'd0;
        else if (state == IDLE || (state == RED && timer_done))
            cnt_reg <= 7'd0;
        else if (tick )
            cnt_reg <= cnt_reg + 1;
    end

endmodule