library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MEF is
    port(
        clk : in  std_logic;
        rst : in  std_logic;
        bn  : in  std_logic_vector(1 downto 0);
        en  : out std_logic_vector(3 downto 0)
    );
end entity;

architecture Behavioral of MEF is
    type FSM_State is (INIT, S1, S2, S3, S4);
    signal State, NextState : FSM_State;
begin
    -------------------------------------------------------------------
    -- 1. Registre d'état (synchrone)
    -------------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            State <= INIT;
        elsif rising_edge(clk) then
            State <= NextState;
        end if;
    end process;

    -------------------------------------------------------------------
    -- 2. Logique de transition (combinatoire)
    -------------------------------------------------------------------
    process(State, bn)
    begin
        case State is
            when INIT =>
                if bn /= "00" then
                    NextState <= S1;
                else
                    NextState <= INIT;
                end if;

            when S1 =>
                if bn /= "00" then
                    NextState <= S2;
                else
                    NextState <= S1;
                end if;

            when S2 =>
                if bn /= "00" then
                    NextState <= S3;
                else
                    NextState <= S2;
                end if;

            when S3 =>
                if bn /= "00" then
                    NextState <= S4;
                else
                    NextState <= S3;
                end if;

            when S4 =>
                if bn /= "00" then
                    NextState <= INIT;
                else
                    NextState <= S4;
                end if;

            when others =>
                NextState <= INIT;
        end case;
    end process;

    -------------------------------------------------------------------
    -- 3. Logique de sortie (combinatoire)
    -------------------------------------------------------------------
    process(State)
    begin
        case State is
            when S1   => en <= x"0";
            when S2   => en <= x"1";
            when S3   => en <= x"2";
            when S4   => en <= x"3";
            when others => en <= x"5";
        end case;
    end process;
end architecture;
