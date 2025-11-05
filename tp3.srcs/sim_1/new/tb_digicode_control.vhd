library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_digicode_top is
end tb_digicode_top;

architecture Behavioral of tb_digicode_top is

    -- Déclaration du composant Top-Level
    component digicode_top
        Port ( mclk : in STD_LOGIC;
               sw : in STD_LOGIC_VECTOR (7 downto 0);
               btnC : in STD_LOGIC; -- Bouton '1'
               btnL : in STD_LOGIC; -- Bouton '0'
               btnR : in STD_LOGIC; -- Bouton '2'
               btnU : in STD_LOGIC; -- Bouton 'Reset' (BTN3)
               led : out STD_LOGIC_VECTOR (1 downto 0));
    end component;

    -- Signaux locaux (Ports d'UUT)
    signal mclk_s : STD_LOGIC := '0';
    -- Code propriétaire '1020' : sw = "01001000"
    signal sw_s : STD_LOGIC_VECTOR(7 downto 0) := "01001000";
    signal btnC_s : STD_LOGIC := '0';
    signal btnL_s : STD_LOGIC := '0';
    signal btnR_s : STD_LOGIC := '0';
    signal btnU_s : STD_LOGIC := '1'; -- Reset actif à '1' (pour le début)
    signal led_o : STD_LOGIC_VECTOR(1 downto 0);
    
    -- Constantes de temps
    constant C_MCLK_PERIOD : time := 10 ns; -- Période pour 100 MHz
    -- Délai entre les appuis sur les boutons (doit être > 50 ns pour être vu par l'horloge lente)
    constant C_BTN_HOLD_TIME : time := 50 ms; 

begin

    -- Instance de l'UUT
    UUT : digicode_top
        port map (
            mclk => mclk_s,
            sw   => sw_s,
            btnC => btnC_s,
            btnL => btnL_s,
            btnR => btnR_s,
            btnU => btnU_s,
            led  => led_o
        );

    -- Générateur d'horloge maître (100 MHz)
    clk_gen: process
    begin
        loop
            mclk_s <= not mclk_s;
            wait for C_MCLK_PERIOD / 2;
        end loop;
    end process clk_gen;

    -- Générateur de stimuli
    stimulus: process
    begin
        -- 1. Reset du système
        btnU_s <= '1';
        wait for 100 ns;

        -- 2. Démarrage (Relâchement du Reset)
        btnU_s <= '0';
        wait for 10 ms;

        -- Séquence d'entrée : '1020'
        
        -- Digit 1 : Appui sur BTNC ('1')
        btnC_s <= '1';
        wait for C_BTN_HOLD_TIME; 
        btnC_s <= '0';
        wait for 5 ms; -- Laisse le pulse s'éteindre

        -- Digit 2 : Appui sur BTNL ('0')
        btnL_s <= '1';
        wait for C_BTN_HOLD_TIME; 
        btnL_s <= '0';
        wait for 5 ms; 

        -- Digit 3 : Appui sur BTNR ('2')
        btnR_s <= '1';
        wait for C_BTN_HOLD_TIME;
        btnR_s <= '0';
        wait for 5 ms; 

        -- Digit 4 : Appui sur BTNL ('0')
        btnL_s <= '1';
        wait for C_BTN_HOLD_TIME;
        btnL_s <= '0';

        -- Attendre la fin du processus (Pass ou Fail)
        wait for 10 ms; 
        
        -- Vérification (led_o doit être "01" : led(1) = 1 (PASS))
        
        -- ----------------------------------------------------
        -- Test d'erreur : Reset et tentative FAUSSE : '2222'
        -- ----------------------------------------------------
        
        -- Reset
        btnU_s <= '1';
        wait for 100 ns;
        btnU_s <= '0';
        wait for 10 ms;

        -- Digit 1 : BTNR ('2') - Correct pour le 1er digit
        btnR_s <= '1';
        wait for C_BTN_HOLD_TIME; 
        btnR_s <= '0';
        wait for 5 ms;

        -- Digit 2 : BTNR ('2') - Faux ! (Le code attend '0')
        btnR_s <= '1';
        wait for C_BTN_HOLD_TIME; 
        btnR_s <= '0';
        
        -- Laisse le temps au MEF d'aller à l'état FAIL
        wait for 100 ms; 
        -- led_o doit être "10" : led(0) = 1 (FAIL)

        wait; -- Fin de la simulation
    end process stimulus;

end Behavioral;