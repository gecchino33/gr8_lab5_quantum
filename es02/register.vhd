library ieee;
use ieee.std_logic_1164.all;

entity register8 is
    port (
        clk, rst_n : in std_logic;
        d        : in std_logic_vector(7 downto 0);
        q        : out std_logic_vector(7 downto 0)
    );
end entity;

architecture synchronous_reset of register8 is
begin
    bits : for i in d'range generate
        bit_ff : entity work.flipflop(synchronous_reset)
            port map (clk => clk, rst_n => rst_n, d => d(i), q => q(i));
    end generate;
end architecture;

architecture asynchronous_reset of register8 is
begin
    bits : for i in d'range generate
        bit_ff : entity work.flipflop(asynchronous_reset)
            port map (clk => clk, rst_n => rst_n, d => d(i), q => q(i));
    end generate;
end architecture;
