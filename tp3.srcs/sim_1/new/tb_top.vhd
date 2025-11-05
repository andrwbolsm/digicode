library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_top_digicode is
end tb_top_digicode;

architecture Behavioral of tb_top_digicode is

    component top_digicode
        port(
            btn  : in std_logic_vector(3 downto 0);
            sw   : in std_logic_vector(7 downto 0);
            mclk : in std_logic;
            id   : out std_logic_vector(1 downto 0)  -- id(1)=pass, id(0)=fail
        );
    end component;

    -- Sinais locais
    signal mclk_s : std_logic := '0';
    signal sw_s   : std_logic_vector(7 downto 0) := "01000010"; -- Código proprietário "1020"
    signal btn_s  : std_logic_vector(3 downto 0) := (others => '0'); -- BTN0, BTN1, BTN2, BTN3
    signal id_s   : std_logic_vector(1 downto 0);

    constant CLK_PERIOD : time := 10 ns;   -- Clock principal
    constant BTN_HOLD   : time := 50 ms;   -- Tempo de pressionamento do botão

begin

    -- Instancia DUT
    DUT: top_digicode
        port map(
            btn  => btn_s,
            sw   => sw_s,
            mclk => mclk_s,
            id   => id_s
        );

    -- Geração do clock principal
    clk_proc: process
    begin
        while true loop
            mclk_s <= '0';
            wait for CLK_PERIOD/2;
            mclk_s <= '1';
            wait for CLK_PERIOD/2;
        end loop;
    end process;

    -- Processo de estímulo
    stim_proc: process
    begin
        -- 1) Reset inicial
        btn_s(3) <= '1';  -- BTN3
        wait for 10 ms;
        btn_s(3) <= '0';
        wait for 10 ms;

        -- 2) Entrar código correto "1020" (BTN0=0, BTN1=1, BTN2=2)
        -- Digit 1 = 1 -> BTN1
        btn_s(1) <= '1'; wait for BTN_HOLD; btn_s(1) <= '0'; wait for 10 ms;
        -- Digit 2 = 0 -> BTN0
        btn_s(0) <= '1'; wait for BTN_HOLD; btn_s(0) <= '0'; wait for 10 ms;
        -- Digit 3 = 2 -> BTN2
        -- Digit 4 = 0 -> BTN0
        btn_s(0) <= '1'; wait for BTN_HOLD; btn_s(0) <= '0'; wait for 10 ms;
        
        btn_s(2) <= '1'; wait for BTN_HOLD; btn_s(2) <= '0'; wait for 10 ms;

        wait for 20 ms; -- Deixa a MEF atualizar LEDs
    end process;

end Behavioral;
