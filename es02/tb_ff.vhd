library ieee;
use ieee.std_logic_1164.all;

entity tb_ff is
end entity;

architecture sim of tb_ff is
    constant clock_period : time := 20 ns;
    signal clk : std_logic := '0';
    signal rst_n : std_logic := '1';
    signal d_bit : std_logic := '0';
    signal q_bit_sync, q_bit_async : std_logic;
begin
    ff_sync : entity work.flipflop(synchronous_reset)
        port map (clk => clk, rst_n => rst_n, d => d_bit, q => q_bit_sync);

    ff_async : entity work.flipflop(asynchronous_reset)
        port map (clk => clk, rst_n => rst_n, d => d_bit, q => q_bit_async);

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
            expected_sync, expected_async : std_logic
        ) is
        begin
            wait for 1 ns;
            assert q_bit_sync = expected_sync report phase & ": synchronous flip-flop" severity failure;
            assert q_bit_async = expected_async report phase & ": asynchronous flip-flop" severity failure;
        end procedure;
    begin
        d_bit <= '1';
        rst_n <= '0';
        wait until rising_edge(clk);
        check_outputs("Initial reset with nonzero data", '0', '0');

        rst_n <= '1';
        check_outputs("Reset release while clock is high", '0', '0');
        wait until falling_edge(clk);
        check_outputs("Falling edge", '0', '0');
        wait until rising_edge(clk);
        check_outputs("First capture", '1', '1');

        d_bit <= '0';
        check_outputs("Data changes while clock is high", '1', '1');
        wait until falling_edge(clk);
        check_outputs("Hold at falling edge", '1', '1');

        rst_n <= '0';
        check_outputs("Reset asserted between rising edges", '1', '0');
        rst_n <= '1';
        check_outputs("Short reset released before rising edge", '1', '0');
        wait until rising_edge(clk);
        check_outputs("Capture after short reset", '0', '0');

        wait until falling_edge(clk);
        d_bit <= '1';
        wait until rising_edge(clk);
        check_outputs("Capture all ones", '1', '1');

        rst_n <= '0';
        check_outputs("Reset asserted while clock is high", '1', '0');
        wait until falling_edge(clk);
        check_outputs("Reset held at falling edge", '1', '0');
        wait until rising_edge(clk);
        check_outputs("Reset takes priority at rising edge", '0', '0');
        rst_n <= '1';
        check_outputs("Outputs stay reset until next rising edge", '0', '0');

        wait until falling_edge(clk);
        wait until rising_edge(clk);
        check_outputs("Capture resumes", '1', '1');

        report "es02: all flip-flop checks passed";
        std.env.finish;
    end process;
end architecture;
