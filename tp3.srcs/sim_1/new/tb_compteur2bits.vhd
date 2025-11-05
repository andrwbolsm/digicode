library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_compteur2bits is
end entity;

architecture sim of tb_compteur2bits is
    component compteur is
        port(
            clk190 : in std_logic;
            rst    : in std_logic;
            Q      : out unsigned(1 downto 0)
        );
    end component;

    signal clk190 : std_logic := '0';
    signal rst    : std_logic := '0';
    signal Q      : unsigned(1 downto 0);

begin
    uut: compteur
        port map(
            clk190 => clk190,
            rst    => rst,
            Q      => Q
        );

    clk_process: process
    begin
        clk190 <= '0';
        wait for 5 ns;
        clk190 <= '1';
        wait for 5 ns;
    end process;

    stim_proc: process
    begin
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 200 ns;
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 100 ns;
        wait;
    end process;
end architecture;
