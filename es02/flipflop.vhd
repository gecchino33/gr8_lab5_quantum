library ieee;
use ieee.std_logic_1164.all;

entity flipflop is
    port (
        clk, rst_n, d : in std_logic;
        q           : out std_logic
    );
end entity;

architecture synchronous_reset of flipflop is
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                q <= '0';
            else
                q <= d;
            end if;
        end if;
    end process;
end architecture;

architecture asynchronous_reset of flipflop is
begin
    process (clk, rst_n)
    begin
        if rst_n = '0' then
            q <= '0';
        elsif rising_edge(clk) then
            q <= d;
        end if;
    end process;
end architecture;
