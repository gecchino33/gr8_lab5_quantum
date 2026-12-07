library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder_behav is
    port (
        a, b : in std_logic_vector(7 downto 0);
        cin  : in std_logic;
        sum  : out std_logic_vector(7 downto 0);
        cout : out std_logic
    );
end entity;

architecture behavioral of adder_behav is
    signal result : unsigned(8 downto 0);
begin
    result <= resize(unsigned(a), result'length) +
              resize(unsigned(b), result'length) +
              unsigned'(0 => cin);

    sum <= std_logic_vector(result(7 downto 0));
    cout <= result(8);
end architecture;
