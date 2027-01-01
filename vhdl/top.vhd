library ieee;
use ieee.std_logic_1164.all;

entity top is
    generic (
        MAX_CNT : positive := 999999;   -- 1 s at 1 MHz
        GREEN_LIMIT  : positive := 49;
        YELLOW_LIMIT : positive := 69;
        RED_LIMIT : positive := 89
    );
    port (
        clk, rst, start : in  std_logic;
        y : out std_logic_vector(2 downto 0)  -- red, yellow, green
    );
end entity;

architecture rtl of top is
    signal tick : std_logic;                     -- tick generator -> counter
    signal timer_done : std_logic;                     -- counter -> FSM
    signal state : std_logic_vector(1 downto 0);  -- FSM -> counter and en
    signal en: std_logic;
begin

    -- Count in every state except IDLE
    en <= '0' when state = "00" else '1';

    u_tick : entity work.tick_gen
        generic map (max_cnt => MAX_CNT)
        port map (
            clk => clk,
            rst => rst,
            en  => en,
            tick => tick,
            tick_cnt => open      -- not used here
        );

    u_count : entity work.counter
        generic map (
            GREEN_LIMIT  => GREEN_LIMIT,
            YELLOW_LIMIT => YELLOW_LIMIT,
            RED_LIMIT    => RED_LIMIT
        )
        port map (
            clk  => clk,
            rst  => rst,
            tick => tick,
            state => state,
            timer_done => timer_done,
            cnt_reg => open    -- not used here
        );

    u_fsm : entity work.fsm
        port map (
            clk => clk,
            rst => rst,
            start => start,
            timer_done => timer_done,
            y => y,
            state => state
        );

end architecture;