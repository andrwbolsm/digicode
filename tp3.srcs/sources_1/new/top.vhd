library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
    Port(
      btn: in std_logic_vector(3 downto 0);
      sw: in std_logic_vector(7 downto 0);
      mclk: in std_logic;
      id: out std_logic_vector(1 downto 0);
      seg  : out std_logic_vector(6 downto 0);
      an   : out std_logic_vector(3 downto 0) 
    );
end top;

architecture Behavioral of top is

signal en_s : std_logic_vector(3 downto 0);

component top_digicode
  Port (
      btn: in std_logic_vector(3 downto 0);
      sw: in std_logic_vector(7 downto 0);
      mclk: in std_logic;
      en  : out std_logic_vector(3 downto 0);
      id: out std_logic_vector(1 downto 0)
  ); 
end component;

component display_top
    port(
        btn3 : in  std_logic;                         
        mclk : in  std_logic;
        en  : in std_logic_vector(3 downto 0);                      
        btn  : in  std_logic_vector(2 downto 0);       
        seg  : out std_logic_vector(6 downto 0);      
        an   : out std_logic_vector(3 downto 0)       
    );
end component; 

begin    
    UUT1: top_digicode
        port map(
            btn => btn,
            sw => sw,
            mclk => mclk,
            en => en_s,
            id => id
        );
        
    UUT2: display_top
        port map(
            btn3 => btn(3),
            mclk => mclk,
            en => en_s,
            btn => btn(2 downto 0),
            seg => seg,
            an => an 
        );
end Behavioral;
