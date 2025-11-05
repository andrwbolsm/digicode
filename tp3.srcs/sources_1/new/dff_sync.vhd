library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff_rs is
    port(
            clk, d, rst: in std_logic;
            q: out std_logic
    );
end dff_rs;

architecture Behavioral of dff_rs is

begin
    process(clk, rst)
        begin
            if clk'event and clk='1' then
                if rst = '1' then
                    q <= '0';
                else 
                    q <= d;
                end if;
            end if;
        end process;
end Behavioral;
