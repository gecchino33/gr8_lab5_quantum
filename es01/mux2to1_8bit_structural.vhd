library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_8bit_structural is
    port (
        a, b : in std_logic_vector(7 downto 0);
        sel  : in std_logic;
        y    : out std_logic_vector(7 downto 0)
    );
end entity;

architecture structural of mux2to1_8bit_structural is
    component mux2to1_structural is
        port (
            a, b, sel : in std_logic;
            y         : out std_logic
        );
    end component;
begin
    bits : for i in a'range generate
        select_bit : mux2to1_structural
            port map (a => a(i), b => b(i), sel => sel, y => y(i));
    end generate;
end architecture;
