library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_struct is
    port (
        a, b, c, d : in std_logic_vector(7 downto 0);
        sel        : in std_logic_vector(1 downto 0);
        y          : out std_logic_vector(7 downto 0)
    );
end entity;

architecture structural of mux4to1_struct is
    component mux2to1_8bit_structural is
        port (
            a, b : in std_logic_vector(7 downto 0);
            sel  : in std_logic;
            y    : out std_logic_vector(7 downto 0)
        );
    end component;

    signal ab, cd : std_logic_vector(y'range);
begin
    select_ab : mux2to1_8bit_structural
        port map (a => a, b => b, sel => sel(0), y => ab);

    select_cd : mux2to1_8bit_structural
        port map (a => c, b => d, sel => sel(0), y => cd);

    select_output : mux2to1_8bit_structural
        port map (a => ab, b => cd, sel => sel(1), y => y);
end architecture;
