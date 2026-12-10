library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_adder is
end entity;

architecture sim of tb_adder is
    constant clock_period : time := 10 ns;
    signal clk : std_logic := '0';
    signal a, b : std_logic_vector(7 downto 0);
    signal cin, cout_struct, cout_behav : std_logic;
    signal sum_struct, sum_behav : std_logic_vector(7 downto 0);
begin
    ripple_carry_dut : entity work.adder_struct
        port map (a => a, b => b, cin => cin, sum => sum_struct, cout => cout_struct);

    behavioral_dut : entity work.adder_behav
        port map (a => a, b => b, cin => cin, sum => sum_behav, cout => cout_behav);

    clock_driver : process
    begin
        clk <= '0';
        wait for clock_period / 2;
        clk <= '1';
        wait for clock_period / 2;
    end process;

    stimulus : process
        variable expected : std_logic_vector(8 downto 0);
    begin
        for lhs in 0 to 255 loop
            for rhs in 0 to 255 loop
                for carry_in in 0 to 1 loop
                    a <= std_logic_vector(to_unsigned(lhs, a'length));
                    b <= std_logic_vector(to_unsigned(rhs, b'length));
                    cin <= to_unsigned(carry_in, 1)(0);
                    expected := std_logic_vector(to_unsigned(lhs + rhs + carry_in, expected'length));

                    wait until rising_edge(clk);
                    assert (cout_struct & sum_struct) = expected
                        report "Ripple-carry: " & integer'image(lhs) & " + " &
                               integer'image(rhs) & " + " & integer'image(carry_in)
                        severity failure;
                    assert (cout_behav & sum_behav) = expected
                        report "Behavioral: " & integer'image(lhs) & " + " &
                               integer'image(rhs) & " + " & integer'image(carry_in)
                        severity failure;
                    wait until falling_edge(clk);
                end loop;
            end loop;
        end loop;

        report "es03: all 131072 combinations passed for both adders";
        std.env.finish;
    end process;
end architecture;
