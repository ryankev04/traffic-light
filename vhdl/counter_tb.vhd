library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity counter_tb is 
end entity;

architecture sim of counter_tb is 
     signal clk: std_logic := '0';
     signal rst: std_logic := '0';
     signal tick: std_logic;
     signal state:std_logic_vector(1 downto 0) := "00"; 
     signal timer_done: std_logic;
     signal cnt_reg: unsigned (6 downto 0);
begin
    -- Clock period: 10 ns
    clk <= not clk after 5 ns;

    dut : entity work.counter
        generic map (
            GREEN_LIMIT  => 4,
            YELLOW_LIMIT => 6,
            RED_LIMIT    => 8
        )
        port map (
            clk => clk,
            rst => rst,
            tick => tick,
            state => state,
            timer_done => timer_done,
            cnt_reg => cnt_reg
        );
        process
            begin
        -- t = 0: reset on, IDLE
        rst   <= '1';
        tick  <= '0';
        state <= "00";
        wait for 20 ns;

        -- t = 20: reset off, still IDLE
        rst <= '0';
        wait for 20 ns;

        -- We play the FSM and change state by hand
        -- t = 40: GREEN
        tick  <= '1';
        state <= "01";
        wait for 50 ns;

        -- t = 90: YELLOW
        state <= "10";
        wait for 20 ns;

        -- t = 110: RED
        state <= "11";
        wait for 20 ns;

        -- t = 130: GREEN again
        state <= "01";
        wait for 70 ns;

        -- t = 200: end
        std.env.finish;
        end process;    
end architecture;
