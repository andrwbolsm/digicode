library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_message is
    port(
        clk3  : in  std_logic;
        rst   : in  std_logic;
        E1, E2, E3, E4 : out std_logic_vector(3 downto 0)
    );
end reg_message;

architecture Behavioral of reg_message is
    signal msg_reg : std_logic_vector(71 downto 0);
    constant MSG_INIT : std_logic_vector(71 downto 0) :=
        x"A" & x"5" & x"C" & x"7" & x"1" & x"7" & x"E" & x"C" &
        x"7" & x"4" & x"5" & x"E" & x"B" & x"9" & x"A" & x"0" &
        x"0" & x"0";
begin
    process(clk3)
    begin
        if rising_edge(clk3) then
            if rst = '1' then
                msg_reg <= MSG_INIT;
            else
                msg_reg <= msg_reg(67 downto 0) & x"0";
            end if;
        end if;
    end process;

    E1 <= msg_reg(71 downto 68);
    E2 <= msg_reg(67 downto 64);
    E3 <= msg_reg(63 downto 60);
    E4 <= msg_reg(59 downto 56);
end Behavioral;
