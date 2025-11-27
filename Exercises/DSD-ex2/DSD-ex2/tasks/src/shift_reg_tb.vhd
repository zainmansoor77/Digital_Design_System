library IEEE;
use IEEE.STD_LOGIC_1164.all;


entity shift_reg_tb is
--  Port ( );
end shift_reg_tb;

architecture sim of shift_reg_tb is

  component shift_reg is
    generic(N : natural);
    port(
      clk_i  : in  std_logic;
      rst_i  : in  std_logic;
      load_i : in  std_logic;
      data_i : in  std_logic;
      data_o : out std_logic_vector (N-1 downto 0)
      );
  end component shift_reg;

  constant N: natural:=4;

  signal clk_s    : std_logic;
  signal rst_s    : std_logic;
  signal load_s : std_logic;
  signal data_i_s : std_logic;
  signal data_o_s : std_logic_vector(N-1 downto 0);

  constant clk_period : time := 10 ns;

begin
  uut : shift_reg
    generic map(N => N)
    port map (clk_i => clk_s,
              rst_i => rst_s,
              load_i => load_s,
              data_i => data_i_s,
              data_o => data_o_s
              );

  clk_process : process
  begin
    clk_s <= '0';
    wait for clk_period / 2;
    clk_s <= '1';
    wait for clk_period / 2;
  end process;

  stimuli : process
  begin
    rst_s <= '1';
    load_s <= '0';
    data_i_s <= '0';
    wait for 10ns;
    rst_s <= '0';
    load_s<= '1';
    data_i_s<= '0';
    wait for 10ns;
    data_i_s<= '1';
    wait for 10ns;
    data_i_s<= '0';
    wait for 10ns;
    data_i_s<= '0';
    wait for 10ns;
    data_i_s<= '1';
    wait for 10ns;
    load_s<= '0';
    wait for 60 ns;
  end process;

end architecture;
