library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_saisie is
    port(
        clk  : in  std_logic;
        rst  : in  std_logic;
        en   : in  std_logic_vector(3 downto 0);          -- en(0..3)
        bn   : in  std_logic_vector(2 downto 0);          -- bus commun
        E1, E2, E3, E4 : out std_logic_vector(3 downto 0) -- Digit0..3
    );
end entity;

architecture Behavioral of reg_saisie is
    signal R0, R1, R2, R3 : std_logic_vector(3 downto 0) := (others => '1'); -- x"F" actif-bas = éteint
    signal digit : std_logic_vector(3 downto 0);
begin
    process(bn)
    begin
        case bn is
            when "001" => digit <= x"0";
            when "010" => digit <= x"1";
            when "100" => digit <= x"2";
            when others => digit <= x"F";
        end case;
    end process;

    -- 4 registres avec enable indépendants
    process(en, clk, rst)
    begin   
        if rst = '1' then
            R0 <= x"F";
            R1 <= x"F";
            R2 <= x"F";
            R3 <= x"F";
        elsif rising_edge(clk) then
            if en = x"0" then
                R0 <= digit;
                R1 <= x"F"; R2 <= x"F"; R3 <= x"F";
                end if;                   
            if en = x"1" then 
                R1 <= digit; 
                R2 <= x"F"; R3 <= x"F";
                end if;  -- Digit0
            if en=x"2" then 
                R2 <= digit;
                R3 <= x"F"; 
                end if;  -- Digit1
            if en=x"3" then R3 <= digit; end if;  -- Digit3
       end if;
   end process;

    E1 <= R0;  -- Digit0
    E2 <= R1;  -- Digit1
    E3 <= R2;  -- Digit2
    E4 <= R3;  -- Digit3
end architecture;
