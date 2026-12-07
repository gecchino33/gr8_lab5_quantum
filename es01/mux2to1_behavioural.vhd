library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2to1_behavioural is
    Port (
        A   : in  STD_LOGIC;
        B   : in  STD_LOGIC;
        SEL : in  STD_LOGIC;
        Y   : out STD_LOGIC
    );
end mux2to1_behavioural;

architecture Behavioral of mux2to1_behavioural is
begin
    -- Assegnazione condizionale concorrente (Dataflow/Behavioral)
    Y <= A when SEL = '0' else B;

    -- Alternativa con processo sequenziale:
    -- process(A, B, SEL)
    -- begin
    --     if SEL = '0' then
    --         Y <= A;
    --     else
    --         Y <= B;
    --     end if;
    -- end process;
end Behavioral;