library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_clk_div is
end entity;

architecture Behavioral of tb_clk_div is

    -- Composant à tester
    component clk_div
        generic(N : integer := 19);
        port(
            clk, rst : in std_logic;
            q : out std_logic_vector(N-1 downto 0)
        );
    end component;

    -- Signaux de test
    signal clk_tb  : std_logic := '0';
    signal rst_tb  : std_logic := '0';
    signal q_tb    : std_logic_vector(18 downto 0);

    constant CLK_PERIOD : time := 10 ns;  -- 100 MHz

begin

    -- Instanciation du composant
    UUT: clk_div
        generic map(N => 19)
        port map(
            clk => clk_tb,
            rst => rst_tb,
            q   => q_tb
        );

    -- Génération de l'horloge
    clk_process : process
    begin
        loop
            clk_tb <= '0';
            wait for CLK_PERIOD / 2;
            clk_tb <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Processus de stimulus
    stim_proc : process
    begin
        -- Initialisation et reset
        rst_tb <= '1';
        wait for 20 ns;
        rst_tb <= '0';

        -- Laisse le compteur tourner pendant un certain temps
        wait for 2000 ns;

        -- Réinitialisation intermédiaire
        rst_tb <= '1';
        wait for 20 ns;
        rst_tb <= '0';

        -- Laisse le compteur continuer
        wait for 2000 ns;

        -- Fin de simulation
        wait;
    end process;

end architecture;
