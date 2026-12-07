library ieee;
use ieee.std_logic_1164.all;

entity tb_reg is
end entity;

architecture sim of tb_reg is
    constant clock_period : time := 20 ns;
    signal clk : std_logic := '0';
    signal rst_n : std_logic := '1';
    signal d_word : std_logic_vector(7 downto 0) := x"00";
    signal q_word_sync, q_word_async : std_logic_vector(7 downto 0);
begin
    reg_sync : entity work.register8(synchronous_reset)
        port map (clk => clk, rst_n => rst_n, d => d_word, q => q_word_sync);

    reg_async : entity work.register8(asynchronous_reset)
        port map (clk => clk, rst_n => rst_n, d => d_word, q => q_word_async);

    clock_driver : process
    begin
        clk <= '0';
        wait for clock_period / 2;
        clk <= '1';
        wait for clock_period / 2;
    end process;

    stimulus : process
        procedure check_outputs (
            phase : string;
            expected_sync, expected_async : std_logic_vector(7 downto 0)
        ) is
        begin
            wait for 1 ns;
            assert q_word_sync = expected_sync report phase & ": synchronous register" severity failure;
            assert q_word_async = expected_async report phase & ": asynchronous register" severity failure;
        end procedure;
    begin
        d_word <= x"A5";
        rst_n <= '0';
        wait until rising_edge(clk);
        check_outputs("Initial reset with nonzero data", x"00", x"00");

        rst_n <= '1';
        check_outputs("Reset release while clock is high", x"00", x"00");
        wait until falling_edge(clk);
        check_outputs("Falling edge", x"00", x"00");
        wait until rising_edge(clk);
        check_outputs("First capture", x"A5", x"A5");

        d_word <= x"5A";
        check_outputs("Data changes while clock is high", x"A5", x"A5");
        wait until falling_edge(clk);
        check_outputs("Hold at falling edge", x"A5", x"A5");

        rst_n <= '0';
        check_outputs("Reset asserted between rising edges", x"A5", x"00");
        rst_n <= '1';
        check_outputs("Short reset released before rising edge", x"A5", x"00");
        wait until rising_edge(clk);
        check_outputs("Capture after short reset", x"5A", x"5A");

        wait until falling_edge(clk);
        d_word <= x"FF";
        wait until rising_edge(clk);
        check_outputs("Capture all ones", x"FF", x"FF");

        rst_n <= '0';
        check_outputs("Reset asserted while clock is high", x"FF", x"00");
        wait until falling_edge(clk);
        check_outputs("Reset held at falling edge", x"FF", x"00");
        wait until rising_edge(clk);
        check_outputs("Reset takes priority at rising edge", x"00", x"00");
        rst_n <= '1';
        check_outputs("Outputs stay reset until next rising edge", x"00", x"00");

        wait until falling_edge(clk);
        wait until rising_edge(clk);
        check_outputs("Capture resumes", x"FF", x"FF");

        report "es02: all register checks passed";
        std.env.finish;
    end process;
end architecture;
