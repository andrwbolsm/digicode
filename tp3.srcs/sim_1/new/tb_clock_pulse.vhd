library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_clock_pulse is
end tb_clock_pulse;

architecture test of tb_clock_pulse is

    -- Componente sob teste
    component clock_pulse
        port(
            rst, clk, entree : in std_logic;
            sortie : out std_logic
        );
    end component;

    -- Sinais para simulação
    signal rst, clk, entree, sortie : std_logic := '0';
    constant CLK_PERIOD : time := 10 ns;

begin

    -- Instancia o DUT (Device Under Test)
    DUT: clock_pulse
        port map(
            rst => rst,
            clk => clk,
            entree => entree,
            sortie => sortie
        );

    -------------------------------------------------------------------
    -- Geração de clock
    -------------------------------------------------------------------
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -------------------------------------------------------------------
    -- Estímulos de entrada
    -------------------------------------------------------------------
    stim_proc : process
    begin
        report "Início da simulação";

        -- Reset
        rst <= '1';
        wait for 2 * CLK_PERIOD;
        rst <= '0';
        wait for CLK_PERIOD;

        -- 1) Entree em '0'
        entree <= '0';
        wait for 5 * CLK_PERIOD;

        -- 2) Pulso de subida (espera-se saída '1' por um ciclo)
        entree <= '1';
        wait for 5 * CLK_PERIOD;

        -- 3) Retorna para '0'
        entree <= '0';
        wait for 10 * CLK_PERIOD;

        -- 4) Outro pulso mais curto
        entree <= '1';
        wait for 2 * CLK_PERIOD;
        entree <= '0';
        wait for 10 * CLK_PERIOD;

        report "Fim da simulação";
        wait;
    end process;

end test;
