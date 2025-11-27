library IEEE;
use IEEE.STD_LOGIC_1164.all;


entity johnson_cnt_tb is
--  Port ( );
end johnson_cnt_tb;

architecture sim of johnson_cnt_tb is

  component johnson_cnt is
    generic(N : natural);
    port(
      clk_i : in  std_logic;
      rst_i : in  std_logic;
      q_o   : out std_logic_vector(N-1 downto 0));
  end component johnson_cnt;

  signal clk_s : std_logic;
  signal rst_s : std_logic;
  signal q_s   : std_logic_vector(3 downto 0);

  constant clk_period : time := 20 ns;

begin
  uut : johnson_cnt
    generic map(N => 4)
    port map (clk_i => clk_s,
              rst_i => rst_s,
              q_o   => q_s);

  clk_process : process
  begin
    clk_s <= '0';
    wait for clk_period / 2;
    clk_s <= '1';
    wait for clk_period / 2;
  end process;

  stimuli : process
  begin
    rst_s <= '0';
    wait for 20ns;
    rst_s <= '1';
    wait for 80 ns;
    rst_s <= '1';
    wait for 40ns;
    rst_s <= '0';
    wait for 20ns;
    rst_s <= '1';
    wait for 300ns;
  end process;

end architecture;
