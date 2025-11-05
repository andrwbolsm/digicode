library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_display_top is
end entity;

architecture sim of tb_display_top is
    -- composant à tester
    component display_top is
        port(
            btn3 : in  std_logic;
            mclk : in  std_logic;
            seg  : out std_logic_vector(6 downto 0);
            an   : out std_logic_vector(3 downto 0)
        );
    end component;

    -- signaux de test
    signal btn3_s : std_logic := '0';
    signal mclk_s : std_logic := '0';
    signal seg_s  : std_logic_vector(6 downto 0);
    signal an_s   : std_logic_vector(3 downto 0);
begin
    --------------------------------------------------------------------
    -- instanciation du top
    --------------------------------------------------------------------
    uut: display_top
        port map(
            btn3 => btn3_s,
            mclk => mclk_s,
            seg  => seg_s,
            an   => an_s
        );

    --------------------------------------------------------------------
    -- génération d'horloge
    --------------------------------------------------------------------
    clk_process : process
    begin
        mclk_s <= '0';
        wait for 10 ns;     -- période = 20 ns => 50 MHz
        mclk_s <= '1';
        wait for 10 ns;
    end process;

    --------------------------------------------------------------------
    -- scénario de test
    --------------------------------------------------------------------
    stim_proc : process
    begin
        -- reset initial
        btn3_s <= '1';
        wait for 100 ns;
        btn3_s <= '0';

        -- laisser tourner la simulation pour observer le multiplexage
        wait for 10 ms;     -- durée suffisante pour plusieurs cycles d'affichage
        wait;
    end process;
end architecture;
