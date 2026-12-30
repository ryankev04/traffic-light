library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
    generic (
        GREEN_LIMIT  : positive := 49;
        YELLOW_LIMIT : positive := 69;
        RED_LIMIT    : positive := 89
    );
    port (
        clk, rst : in  std_logic;
        tick : in  std_logic;
        state : in  std_logic_vector(1 downto 0);
        timer_done : out std_logic;
        cnt_reg : out unsigned(6 downto 0)
    );
end entity;

architecture rtl of counter is
    constant IDLE : std_logic_vector(1 downto 0) := "00";
    constant GREEN : std_logic_vector(1 downto 0) := "01";
    constant YELLOW : std_logic_vector(1 downto 0) := "10";
    constant RED : std_logic_vector(1 downto 0) := "11";

    signal limit : unsigned(6 downto 0);
    signal timer_done_o : std_logic;
    signal cnt_reg_o : unsigned(6 downto 0);

begin
    timer_done <= timer_done_o;
    cnt_reg <= cnt_reg_o;

        -- Limit mux: each state has its own limit
    process (state)
    begin
        case state is
            when GREEN  => limit <= to_unsigned(GREEN_LIMIT, 7);
            when YELLOW => limit <= to_unsigned(YELLOW_LIMIT, 7);
            when RED => limit <= to_unsigned(RED_LIMIT, 7);
            when others => limit <= (others => '0');
        end case;
    end process;
         --  Comparator 
    timer_done_o <= '1' when cnt_reg_o = limit and tick = '1' else '0';
    

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cnt_reg_o <= (others => '0');
            elsif state = IDLE or (state = RED and timer_done_o = '1') then
                cnt_reg_o <= (others => '0');
            elsif tick = '1' then
                cnt_reg_o <= cnt_reg_o + 1;
            end if;
            -- no else: the register hold the value 
        end if;
    end process;
end architecture;