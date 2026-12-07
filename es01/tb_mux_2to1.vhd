library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux_2to1 is
end entity;

architecture sim of tb_mux_2to1 is
    signal a, b, sel : std_logic;
    signal y_structural, y_behavioral : std_logic;
begin
    structural_dut : entity work.mux2to1_structural
        port map (a => a, b => b, sel => sel, y => y_structural);

    behavioral_dut : entity work.mux2to1_behavioural
        port map (a => a, b => b, sel => sel, y => y_behavioral);

    stimulus : process
        variable inputs : std_logic_vector(2 downto 0);
        variable expected : std_logic;
    begin
        for combination in 0 to 7 loop
            inputs := std_logic_vector(to_unsigned(combination, inputs'length));
            a <= inputs(2);
            b <= inputs(1);
            sel <= inputs(0);
            if inputs(0) = '0' then
                expected := inputs(2);
            else
                expected := inputs(1);
            end if;

            wait for 12.5 ns;
            assert y_structural = expected
                report "2:1 structural: combination " & integer'image(combination)
                severity failure;
            assert y_behavioral = expected
                report "2:1 behavioral: combination " & integer'image(combination)
                severity failure;
        end loop;

        report "2:1: all 8 combinations passed for both implementations";
        wait;
    end process;
end architecture;
