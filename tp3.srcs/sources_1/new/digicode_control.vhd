library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD. ALL;

entity digicode_control is
    port(
        rst, clk: in std_logic;
        sw: in std_logic_vector(7 downto 0);
        bn: in std_logic_vector(1 downto 0);
        en  : out std_logic_vector(3 downto 0);
        pass, fail: out std_logic
    );
end digicode_control;

architecture Behavioral of digicode_control is
    type FSM_State is (INIT, S1, S2, S3, S4, er1, er2, er3, er4);
    signal State, NextState : FSM_State; 

    begin
    
    -- Register Process
    register_process : process(rst, clk)
        begin
            if rst = '1' then
                State <= INIT;    
            elsif rising_edge(clk) then
                State <= NextState;
            end if;
        end process;
        
     -- Next State Logic 
     next_state_logic : process(State, bn)
        begin
            case State is
                when INIT =>
                    if bn = sw(7 downto 6) then 
                        NextState <= S1;
                    else
                        NextState <= er1;
                    end if;
                when S1 =>
                    if bn = sw(5 downto 4) then 
                        NextState <= S2;
                    else
                        NextState <= er2;
                    end if;
                when S2 =>
                    if bn = sw(3 downto 2) then 
                        NextState <= S3;
                    else
                        NextState <= er3;
                    end if;
                when S3 =>
                    if bn = sw(1 downto 0) then 
                        NextState <= S4;
                    else
                        NextState <= er4;
                    end if;
                when S4 | er4 => 
                    if bn = sw(7 downto 6) then 
                        NextState <= S1;
                    else
                        NextState <= er1;
                    end if;
                when er1 =>
                    NextState <= er2;
                when er2 =>
                    NextState <= er3;
                when er3 =>
                    NextState <= er4;
            end case;
        end process;
                    
     -- Output Logic
     output_logic : process(State)
        begin
            case State is
                when INIT =>
                    en <= x"0";
                when S1 | er1 =>
                    en <= x"1";
                when S2 | er2 =>
                    en <= x"2";
                when S3 | er3 =>
                    en <= x"3";    
                when S4 =>
                    pass  <= '1';
                    fail <= '0';
                    en <= x"4";
                when er4 =>
                    pass <= '0';
                    fail <= '1';
                    en <= x"4";
                when others =>
                    pass <= '0';
                    fail <= '0';
                    en <= x"5";
            end case;
       end process;
end Behavioral;
