library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux4x4 is
    port(
        E1, E2, E3, E4 : in  std_logic_vector(3 downto 0); 
        sel            : in  unsigned(1 downto 0);         
        Y              : out std_logic_vector(3 downto 0)  
    );
end entity;

architecture Behavioral of mux4x4 is
begin
    process(sel, E1, E2, E3, E4)
    begin
        case sel is
            when "00"   => Y <= E1;   
            when "01"   => Y <= E2;  
            when "10"   => Y <= E3; 
            when others => Y <= E4;  
        end case;
    end process;
end architecture;
