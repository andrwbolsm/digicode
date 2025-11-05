library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_mux4x4 is
end entity;

architecture sim of tb_mux4x4 is
    -- Composant à tester
    component mux4x4 is
        port(
            E1, E2, E3, E4 : in  std_logic_vector(3 downto 0);
            sel            : in  unsigned(1 downto 0);
            Y              : out std_logic_vector(3 downto 0)
        );
    end component;

    -- Signaux internes
    signal E1, E2, E3, E4 : std_logic_vector(3 downto 0);
    signal sel            : unsigned(1 downto 0) := "00";
    signal Y              : std_logic_vector(3 downto 0);
begin
    --------------------------------------------------------------------
    -- Instanciation du composant testé
    --------------------------------------------------------------------
    uut: mux4x4
        port map(
            E1  => E1,
            E2  => E2,
            E3  => E3,
            E4  => E4,
            sel => sel,
            Y   => Y
        );

    --------------------------------------------------------------------
    -- Stimuli
    --------------------------------------------------------------------
    process
    begin
        -- Valeurs d'entrée
        E1 <= "0001";   -- 1
        E2 <= "0010";   -- 2
        E3 <= "0011";   -- 3
        E4 <= "0100";   -- 4

        -- Test séquentiel des sélections
        sel <= "00"; wait for 20 ns;  -- Y = E1
        sel <= "01"; wait for 20 ns;  -- Y = E2
        sel <= "10"; wait for 20 ns;  -- Y = E3
        sel <= "11"; wait for 20 ns;  -- Y = E4

        -- Fin de simulation
        wait;
    end process;
end architecture;
