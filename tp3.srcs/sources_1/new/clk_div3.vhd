library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clk_div3 is
    generic(N : integer := 6);
    port(
        clk190, rst: in std_logic;
        clk3: out std_logic
    );
end entity;

architecture Behavioral of clk_div3 is
    signal q_buf : std_logic_vector(N-1 downto 0) := (others => '0');
begin
    process(clk190, rst)
    begin
        if rst = '1' then
            q_buf <= (others => '0'); 
        elsif rising_edge(clk190) then
            q_buf <= std_logic_vector(unsigned(q_buf) + 1);
        end if;
        clk3 <= q_buf(N - 1);
    end process;
end architecture;
