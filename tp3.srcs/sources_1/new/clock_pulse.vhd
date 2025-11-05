library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_pulse is
    port(
        rst, clk, entree: in std_logic;
        sortie: out std_logic
    );
end clock_pulse;

architecture Behavioral of clock_pulse is

component dff_rs
    port(
        clk, d, rst: in std_logic;
        q: out std_logic
    );
end component;

signal retard1, retard2, retard3 : std_logic := '0';

begin
    UUT1: dff_rs
        port map(
            clk => clk,
            d   => entree,
            rst => rst,
            q   => retard1
        );

    UUT2: dff_rs
        port map(
            clk => clk,
            d   => retard1,
            rst => rst,
            q   => retard2
        );

    UUT3: dff_rs
        port map(
            clk => clk,
            d   => retard2,
            rst => rst,
            q   => retard3
        );
        
      
    sortie <= retard1 and retard2 and (not retard3);
end Behavioral;
