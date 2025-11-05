library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_gestion_an is
end entity;

architecture sim of tb_gestion_an is
    component gestion_an is
        port(
            sel : in unsigned(1 downto 0);
            an  : out std_logic_vector(3 downto 0)
        );
    end component;

    signal sel : unsigned(1 downto 0) := "00";
    signal an  : std_logic_vector(3 downto 0);
begin
    uut: gestion_an
        port map(sel => sel, an => an);

    process
    begin
        sel <= "00"; wait for 20 ns;
        sel <= "01"; wait for 20 ns;
        sel <= "10"; wait for 20 ns;
        sel <= "11"; wait for 20 ns;
        wait;
    end process;
end architecture;
