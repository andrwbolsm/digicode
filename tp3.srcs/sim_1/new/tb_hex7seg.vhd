library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_hex7seg is
end entity;

architecture sim of tb_hex7seg is
    component hex7seg is
        port(
            digit : in  std_logic_vector(3 downto 0);
            seg   : out std_logic_vector(6 downto 0)
        );
    end component;

    signal digit : std_logic_vector(3 downto 0) := (others => '0');
    signal seg   : std_logic_vector(6 downto 0);
begin
    uut: hex7seg
        port map(
            digit => digit,
            seg   => seg
        );

    process
    begin
        for i in 0 to 15 loop
            digit <= std_logic_vector(to_unsigned(i, 4));
            wait for 20 ns;
        end loop;
        wait;
    end process;
end architecture;
