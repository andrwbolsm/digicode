library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_digicode is
  Port (
      btn: in std_logic_vector(3 downto 0);
      sw: in std_logic_vector(7 downto 0);
      mclk: in std_logic;
      en  : out std_logic_vector(3 downto 0);
      id: out std_logic_vector(1 downto 0)
  );
end top_digicode;

architecture Behavioral of top_digicode is

component clk_div
    generic(N : integer := 19);
    port(
        clk, rst: in std_logic;
        clk190: out std_logic
    );
end component;

component clock_pulse
    port(
        rst, clk, entree: in std_logic;
        sortie: out std_logic
    );
end component;

component digicode_control
    port(
        rst, clk: in std_logic;
        sw: in std_logic_vector(7 downto 0);
        bn: in std_logic_vector(1 downto 0);
        en: out std_logic_vector(3 downto 0);
        pass, fail: out std_logic
    );
end component;

signal clk_190_s, entree_s, pulse: std_logic;
signal id_s, btn_s: std_logic_vector(1 downto 0);

begin

    entree_s <= btn(0) or btn(1) or btn(2);
    btn_s <= btn(2 downto 1); 

    UUT1: clk_div
        port map(
            clk => mclk,
            rst => btn(3),
            clk190 => clk_190_s
        );

    UUT2: clock_pulse
        port map(
            rst => btn(3),
            clk => clk_190_s,
            entree => entree_s,
            sortie => pulse
        );

    UUT3: digicode_control
        port map(
            rst => btn(3),
            clk => pulse,
            sw => sw,
            bn => btn_s,
            en => en,
            pass => id_s(1),
            fail => id_s(0)
        );
    
    id <= id_s;
end Behavioral;

