library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tick_gen is
    generic ( max_cnt : positive := 999999);
    port (
        clk   : in std_logic;
        rst : in std_logic;
        en : in std_logic;
        tick : out std_logic;
        tick_cnt : out  unsigned (19 downto 0)
        
    );
end entity;

architecture rtl of tick_gen is

    signal tick_cnt_o : unsigned (19 downto 0);
    signal tick_o : std_logic;
begin

    tick <= tick_o;
    tick_cnt <= tick_cnt_o;
    tick_o <= '1' when tick_cnt_o = max_cnt else '0';
process (clk, rst)
begin
   if rising_edge(clk) then
    if rst = '1' then
        tick_cnt_o <= (others => '0'); 
    elsif en = '0' or tick_o = '1' then
        tick_cnt_o <= (others => '0');
    
else
    tick_cnt_o <= tick_cnt_o +1 ;
    end if;
   end if; 
end process;
end architecture;