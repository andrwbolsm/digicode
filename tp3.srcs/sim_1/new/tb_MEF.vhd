library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_MEF is
end entity;

architecture sim of tb_MEF is
    -- composant à tester
    component MEF is
        port(
            clk : in  std_logic;
            rst : in  std_logic;
            bn  : in  std_logic_vector(1 downto 0);
            en  : out std_logic_vector(3 downto 0)
        );
    end component;

    -- signaux internes
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal bn  : std_logic_vector(1 downto 0) := "00";
    signal en  : std_logic_vector(3 downto 0);
begin
    -------------------------------------------------------------------
    -- instanciation du composant
    -------------------------------------------------------------------
    uut: MEF
        port map(
            clk => clk,
            rst => rst,
            bn  => bn,
            en  => en
        );

    -------------------------------------------------------------------
    -- génération d'horloge
    -------------------------------------------------------------------
    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    -------------------------------------------------------------------
    -- scénario de test
    -------------------------------------------------------------------
    stim_proc : process
    begin
        -- reset initial
        rst <= '1';
        wait for 30 ns;
        rst <= '0';
        wait for 40 ns;

        -- 1er appui
        bn <= "01"; wait for 40 ns;
        bn <= "00"; wait for 40 ns;

        -- 2e appui
        bn <= "10"; wait for 40 ns;
        bn <= "00"; wait for 40 ns;

        -- 3e appui
        bn <= "11"; wait for 40 ns;
        bn <= "00"; wait for 40 ns;

        -- 4e appui
        bn <= "01"; wait for 40 ns;
        bn <= "00"; wait for 40 ns;

        -- retour à INIT
        wait for 100 ns;
        wait;
    end process;
end architecture;
