library ieee;
use ieee.std_logic_1164.all;

entity fsm_tb is
end entity;

architecture sim of fsm_tb is
    signal clk : std_logic := '0';
    signal rst  : std_logic := '0';
    signal start: std_logic := '0';
    signal timer_done : std_logic := '0';
    signal y : std_logic_vector(2 downto 0);
    signal state : std_logic_vector(1 downto 0);
begin

    -- Clock period: 10 ns
    clk <= not clk after 5 ns;

    dut : entity work.fsm
        port map (
            clk  => clk,
            rst  => rst,
            start => start,
            timer_done => timer_done,
            y  => y,
            state => state
        );

    process
    begin
        -- t = 0: reset on
        rst <= '1';
        wait for 20 ns;

        -- t = 20: reset off, should stay in IDLE
        rst <= '0';
        wait for 20 ns;

        -- t = 40: start for one clock cycle -> GREEN
        start <= '1';
        wait for 10 ns;
        start <= '0';
        wait for 20 ns;

        -- Three one-cycle pulses at t = 70, 100 and 130
        -- -> YELLOW, RED, GREEN
        for i in 1 to 3 loop
            timer_done <= '1';
            wait for 10 ns;
            timer_done <= '0';
            wait for 20 ns;
        end loop;

        wait for 20 ns;
        std.env.finish;    -- t = 180
    end process;

end architecture;