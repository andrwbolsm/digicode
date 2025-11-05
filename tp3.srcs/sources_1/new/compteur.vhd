library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity compteur is
    port(
        clk190 : in std_logic;
        rst    : in std_logic;
        sortie      : out unsigned(1 downto 0)
    );
end entity;

architecture Behavioral of compteur is
    signal count : unsigned(1 downto 0) := (others => '0');
begin
    process(clk190)
    begin
        if rising_edge(clk190) then
            if rst = '1' then
                count <= (others => '0');
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    sortie <= count;
end architecture;
