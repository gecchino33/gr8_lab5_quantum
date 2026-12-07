library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
    port (
        a, b, cin : in std_logic;
        sum, cout : out std_logic
    );
end entity;

architecture rtl of full_adder is
    signal propagate : std_logic;
begin
    propagate <= a xor b;
    sum <= propagate xor cin;
    cout <= (a and b) or (propagate and cin);
end architecture;
