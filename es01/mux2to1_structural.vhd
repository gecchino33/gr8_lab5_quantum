library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2to1_structural is
    Port (
        A : in  STD_LOGIC;
        B : in  STD_LOGIC;
        SEL : in  STD_LOGIC;
        Y : out STD_LOGIC
    );
end mux2to1_structural;

architecture Dataflow of mux2to1_structural is
begin
    Y <= (A and not(SEL)) or (B and SEL);
end Dataflow;