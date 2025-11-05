library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_clock_pulse is
end tb_clock_pulse;

architecture Behavioral of tb_clock_pulse is

    component clock_pulse
        port(
            rst, clk, entree : in std_logic;
            sortie : out std_logic
        );
    end component;

    signal clk_tb     : std_logic := '0';
    signal rst_tb     : std_logic := '0';
    signal entree_tb  : std_logic := '0';
    signal sortie_tb  : std_logic;

    constant CLK_PERIOD : time := 50 ns;

begin

    UUT: clock_pulse
        port map(
            clk => clk_tb,
            rst => rst_tb,
            entree => entree_tb,
            sortie => sortie_tb
        );

    clk_process : process
    begin
        clk_tb <= '0';
        wait for CLK_PERIOD / 2;
        clk_tb <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Stimulus process
    stim_proc : process
    begin
        rst_tb <= '1';
        wait for 20 ns;
        rst_tb <= '0';
        wait for 20 ns;

        entree_tb <= '0';
        wait for 30 ns;

        entree_tb <= '1';
        wait for 40 ns;

        entree_tb <= '0';
        wait for 40 ns;

        entree_tb <= '1';
        wait for 100 ns;

        entree_tb <= '0';
        wait for 50 ns;

        wait;
    end process;

end Behavioral;
