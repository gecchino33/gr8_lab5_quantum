library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux_4to1 is
end entity;

architecture sim of tb_mux_4to1 is
    type input_words is array (0 to 3) of std_logic_vector(7 downto 0);
    signal inputs : input_words;
    signal sel : std_logic_vector(1 downto 0);
    signal y_structural, y_behavioral : std_logic_vector(7 downto 0);
begin
    structural_dut : entity work.mux4to1_structural
        port map (
            a => inputs(0), b => inputs(1), c => inputs(2), d => inputs(3),
            sel => sel, y => y_structural
        );

    behavioral_dut : entity work.mux4to1_behavioral
        port map (
            a => inputs(0), b => inputs(1), c => inputs(2), d => inputs(3),
            sel => sel, y => y_behavioral
        );

    stimulus : process
        variable words : input_words;
    begin
        -- Each input traverses all byte values. Offsets keep the four inputs distinct.
        for value in 0 to 255 loop
            for channel in words'range loop
                words(channel) := std_logic_vector(to_unsigned((value + 63 * channel) mod 256, 8));
            end loop;
            inputs <= words;

            for selection in words'range loop
                sel <= std_logic_vector(to_unsigned(selection, sel'length));
                wait for 10 ns;

                assert y_structural = words(selection)
                    report "4:1 structural: value " & integer'image(value) &
                           ", selection " & integer'image(selection)
                    severity failure;
                assert y_behavioral = words(selection)
                    report "4:1 behavioral: value " & integer'image(value) &
                           ", selection " & integer'image(selection)
                    severity failure;
            end loop;
        end loop;

        report "4:1: all 1024 cases passed for both implementations";
        wait;
    end process;
end architecture;
