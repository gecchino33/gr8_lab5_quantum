library ieee;
use ieee.std_logic_1164.all;

entity adder_struct is
    port (
        a, b : in std_logic_vector(7 downto 0);
        cin  : in std_logic;
        sum  : out std_logic_vector(7 downto 0);
        cout : out std_logic
    );
end entity;

architecture ripple_carry of adder_struct is
    component full_adder is
        port (
            a, b, cin : in std_logic;
            sum, cout : out std_logic
        );
    end component;

    signal carry : std_logic_vector(8 downto 0);
begin
    carry(0) <= cin;

    bits : for i in 0 to 7 generate
        stage : full_adder
            port map (
                a => a(i), b => b(i), cin => carry(i),
                sum => sum(i), cout => carry(i + 1)
            );
    end generate;

    cout <= carry(8);
end architecture;
