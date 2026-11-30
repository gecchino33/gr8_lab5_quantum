library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_behavioral is
    port (
        a, b, c, d : in std_logic_vector(7 downto 0);
        sel        : in std_logic_vector(1 downto 0);
        y          : out std_logic_vector(7 downto 0)
    );
end entity;

architecture behavioral of mux4to1_behavioral is
begin
    process (a, b, c, d, sel)
    begin
        case sel is
            when "00" => y <= a;
            when "01" => y <= b;
            when "10" => y <= c;
            when "11" => y <= d;
            when others => y <= (others => 'X');
        end case;
    end process;
end architecture;
