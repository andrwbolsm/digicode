library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity display_top is
    port(
        btn3 : in  std_logic;                         
        mclk : in  std_logic;                         
        btn  : in  std_logic_vector(2 downto 0);   
        en  : in std_logic_vector(3 downto 0);     
        seg  : out std_logic_vector(6 downto 0); 
        an   : out std_logic_vector(3 downto 0)       
    );
end display_top;

architecture Behavioral of display_top is
    component clk_div
        generic(N : integer := 19);                 
        port(
            clk, rst : in  std_logic;
            clk190   : out std_logic
        );
    end component;

    component compteur
        port(
            clk190 : in  std_logic;
            rst    : in  std_logic;
            sortie : out unsigned(1 downto 0)
        );
    end component;

    component Gestion_an
        port(
            sel : in  unsigned(1 downto 0); 
            rst : in  std_logic;   
            an  : out std_logic_vector(3 downto 0)
        );
    end component;

    component mux4x4 is
        port(
            E1, E2, E3, E4 : in  std_logic_vector(3 downto 0); 
            sel            : in  unsigned(1 downto 0);         
            Y              : out std_logic_vector(3 downto 0)  
        );
    end component;

    component hex7seg
        port(
            hex : in  std_logic_vector(3 downto 0);
            a_to_g   : out std_logic_vector(6 downto 0)
        );
    end component;
    
    component reg_saisie
        port (
            clk  : in  std_logic;
            rst  : in  std_logic;
            en   : in  std_logic_vector(3 downto 0);          -- en(0..3)
            bn  : in  std_logic_vector(2 downto 0); 
            E1, E2, E3, E4 : out std_logic_vector(3 downto 0)
        );
    end component;
   
    signal clk_190_s : std_logic;
    signal rst       : std_logic;
    signal sortie    : unsigned(1 downto 0);
    signal an_s      : std_logic_vector(3 downto 0);
    signal digit_s   : std_logic_vector(3 downto 0);
    
    signal E1_s, E2_s, E3_s, E4_s : std_logic_vector(3 downto 0);

begin
    rst <= btn3;

    UUT1: clk_div
        port map(
            clk    => mclk,
            rst    => rst,
            clk190 => clk_190_s
        );

    UUT2: compteur
        port map(
            clk190 => clk_190_s,
            rst    => rst,
            sortie => sortie
        );

    UUT3: Gestion_an
        port map(
            sel => sortie,
            rst => rst,
            an  => an_s
        );

    UUT5: reg_saisie
        port map(
            clk => clk_190_s,
            rst => rst,
            en => en,
            bn => btn,
            E1  => E1_s,
            E2  => E2_s,
            E3  => E3_s,
            E4  => E4_s
        );

    UUT6: mux4x4
        port map(
            E1  => E1_s,
            E2  => E2_s,
            E3  => E3_s,
            E4  => E4_s,
            sel => sortie,
            Y   => digit_s
        );

    UUT7: hex7seg
        port map(
            hex => digit_s,
            a_to_g   => seg
        );

    an <= an_s;

end Behavioral;
