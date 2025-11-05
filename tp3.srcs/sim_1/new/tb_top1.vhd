library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_top is
end tb_top;

architecture sim of tb_top is
    component top
        Port(
            btn  : in  std_logic_vector(3 downto 0);
            sw   : in  std_logic_vector(7 downto 0);
            mclk : in  std_logic;
            id   : out std_logic_vector(1 downto 0);
            seg  : out std_logic_vector(6 downto 0);
            an   : out std_logic_vector(3 downto 0)
        );
    end component;

    signal btn_s  : std_logic_vector(3 downto 0) := (others => '0');
    signal sw_s   : std_logic_vector(7 downto 0) := (others => '0');
    signal mclk_s : std_logic := '0';
    signal id_s   : std_logic_vector(1 downto 0);
    signal seg_s  : std_logic_vector(6 downto 0);
    signal an_s   : std_logic_vector(3 downto 0);

begin
    UUT: top
        port map(
            btn  => btn_s,
            sw   => sw_s,
            mclk => mclk_s,
            id   => id_s,
            seg  => seg_s,
            an   => an_s
        );

    clk_gen : process
    begin
        mclk_s <= '0';
        wait for 10 ns;
        mclk_s <= '1';
        wait for 10 ns;
    end process;

    stim_proc : process
    begin
        btn_s <= "0000";
        sw_s  <= (others => '0');
        wait for 200 ns;

        btn_s(3) <= '1';
        wait for 100 ns;
        btn_s(3) <= '0';
        wait for 200 ns;

        btn_s(0) <= '1'; wait for 100 ns; btn_s(0) <= '0'; wait for 300 ns;
        btn_s(1) <= '1'; wait for 100 ns; btn_s(1) <= '0'; wait for 300 ns;
        btn_s(2) <= '1'; wait for 100 ns; btn_s(2) <= '0'; wait for 300 ns;
        btn_s(0) <= '1'; wait for 100 ns; btn_s(0) <= '0'; wait for 300 ns;

        sw_s <= "10101010";
        wait for 500 ns;

        btn_s(3) <= '1';
        wait for 100 ns;
        btn_s(3) <= '0';
        wait for 1 us;

        wait;
    end process;
end sim;
