library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Gestion_an is
    port(
        sel : in  unsigned(1 downto 0);
        rst : in  std_logic;                     
        an  : out std_logic_vector(3 downto 0)   
    );
end entity;

architecture Behavioral of Gestion_an is
begin
    process(sel, rst)
    begin
        if rst = '1' then
            an <= "1111";                        
        else
            case sel is
                when "00"   => an <= "0111";    
                when "01"   => an <= "1011";    
                when "10"   => an <= "1101";    
                when others => an <= "1110";  
            end case;
        end if;
    end process;
end architecture;
