library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_structural is
    port (
        a, b, c, d : in std_logic_vector(7 downto 0);
        sel        : in std_logic_vector(1 downto 0);
        y          : out std_logic_vector(7 downto 0)
    );
end entity;

architecture structural of mux4to1_structural is
    signal ab, cd : std_logic_vector(y'range);
begin
    bits : for i in ab'range generate
        select_ab : entity work.mux2to1_structural
            port map (a => a(i), b => b(i), sel => sel(0), y => ab(i));

        select_cd : entity work.mux2to1_structural
            port map (a => c(i), b => d(i), sel => sel(0), y => cd(i));

        select_output : entity work.mux2to1_structural
            port map (a => ab(i), b => cd(i), sel => sel(1), y => y(i));
    end generate;
end architecture;
