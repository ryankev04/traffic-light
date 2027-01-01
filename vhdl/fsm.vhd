library ieee;
use ieee.std_logic_1164.all;

entity fsm is
    port (
        clk, rst : in  std_logic;
        start : in  std_logic;
        timer_done : in  std_logic;
        y : out std_logic_vector(2 downto 0);  -- red, yellow, green
        state : out std_logic_vector(1 downto 0)   -- to the counter
    );
end entity;

architecture rtl of fsm is
    constant IDLE : std_logic_vector(1 downto 0) := "00";
    constant GREEN : std_logic_vector(1 downto 0) := "01";
    constant YELLOW : std_logic_vector(1 downto 0) := "10";
    constant RED : std_logic_vector(1 downto 0) := "11";

    signal cur_state, next_state : std_logic_vector(1 downto 0);
begin

    --  State register
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cur_state <= IDLE;
            else
                cur_state <= next_state;
            end if;
        end if;
    end process;

    --  Next-state logic
    process (all)
    begin
        next_state <= cur_state;    -- stay, unless a line below changes it
        case cur_state is
            when IDLE =>
                if start = '1' then
                    next_state <= GREEN;
                end if;
            when GREEN =>
                if timer_done = '1' then
                    next_state <= YELLOW;
                end if;
            when YELLOW =>
                if timer_done = '1' then
                    next_state <= RED;
                end if;
            when RED =>
                if timer_done = '1' then
                    next_state <= GREEN;
                end if;
            when others =>
                next_state <= IDLE;
        end case;
    end process;

    --  Outputs (Moore: only depend on the state)
    y(2)  <= '1' when cur_state = RED    else '0';
    y(1)  <= '1' when cur_state = YELLOW else '0';
    y(0)  <= '1' when cur_state = GREEN  else '0';
    state <= cur_state;

end architecture;