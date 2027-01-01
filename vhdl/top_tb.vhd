library ieee;
use ieee.std_logic_1164.all;

entity top_tb is
end entity;

architecture sim of top_tb is
    signal clk   : std_logic := '0';
    signal rst   : std_logic := '0';
    signal start : std_logic := '0';
    signal y     : std_logic_vector(2 downto 0);
begin

    -- Clock period: 10 ns
    clk <= not clk after 5 ns;

    -- Small numbers, so one round is 450 ns instead of 90 s
    dut : entity work.top
        generic map (
            MAX_CNT      => 4,
            GREEN_LIMIT  => 4,
            YELLOW_LIMIT => 6,
            RED_LIMIT    => 8
        )
        port map (
            clk   => clk,
            rst   => rst,
            start => start,
            y     => y
        );

    -- Print y every time it changes (like $monitor in Verilog)
    process (y)
    begin
        report "y = " & to_string(y);
    end process;

    process
    begin
        -- t = 0: reset on
        rst <= '1';
        wait for 20 ns;

        -- t = 20: reset off, should wait in IDLE
        rst <= '0';
        wait for 20 ns;

        -- t = 40: press start for one clock cycle
        start <= '1';
        wait for 10 ns;
        start <= '0';

        -- The traffic light now runs by itself for two rounds
        wait for 1000 ns;
        std.env.finish;    -- t = 1050
    end process;

end architecture;