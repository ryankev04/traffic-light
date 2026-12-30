library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tick_generator_tb is
end entity;

architecture sim of tick_generator_tb is 
     signal clk: std_logic := '0';
     signal rst: std_logic := '0';
     signal en:  std_logic := '0';
     signal tick: std_logic;
     signal tick_cnt: unsigned (19 downto 0);
begin

   clk <= not clk after 5 ns;
    dut : entity work.tick_gen
        generic map (max_cnt => 4)
        port map (
            clk => clk,
            rst => rst,
            en => en,
            tick => tick,
            tick_cnt => tick_cnt
        );

        process
        begin
        -- t = 0: reset on, counting off
        rst <= '1';
        en  <= '0';
        wait for 20 ns;

        -- t = 20: reset off, tick_cnt stays at 0
        rst <= '0';
        wait for 20 ns;

        -- t = 40: start counting
        en <= '1';
        wait for 220 ns;

        -- t = 260: stop in the middle of a count
        en <= '0';
        wait for 50 ns;

        -- t = 310: end the simulation
        std.env.finish;
    end process;
end architecture;
