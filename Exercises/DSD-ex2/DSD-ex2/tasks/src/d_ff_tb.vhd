library IEEE;
use IEEE.STD_LOGIC_1164.all;

entity d_ff_tb is
--  Port ( );
end d_ff_tb;

architecture Behavioral of d_ff_tb is

  component d_ff
    port (clk_i   : in  std_logic;
          reset_i : in  std_logic;
          d_i     : in  std_logic;
          q_o     : out std_logic
          );
  end component;

  signal clk_s   : std_logic;
  signal reset_s : std_logic;
  signal d_s     : std_logic;
  signal q_s     : std_logic;

  constant clk_period : time := 20 ns;

begin
  uut : d_ff
    port map (clk_s, reset_s, d_s, q_s);

  clk_process : process
  begin
    clk_s <= '0';
    wait for clk_period / 2;
    clk_s <= '1';
    wait for clk_period / 2;
  end process;

  stimuli : process
    variable err_cnt : integer := 0;
  begin

    reset_s <= '1';
    d_s     <= '0';
    wait for 30 ns;
    if q_s = '1' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 5 ns;
    reset_s <= '0';
    wait for 5 ns;
    d_s     <= '1';
    wait for 5ns;
    if q_s = '1' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 10 ns;
    if q_s = '0' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 5 ns;
    d_s <= '0';
    wait for 5 ns;
    if q_s = '0' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 10 ns;
    if q_s = '1' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 5 ns;
    d_s     <= '1';
    wait for 20 ns;
    d_s     <= '0';
    wait for 20 ns;
    d_s     <= '1';
    wait for 15 ns;
    reset_s <= '1';
    wait for 5 ns;
    if q_s = '0' then
      err_cnt := err_cnt + 1;
    end if;
    wait for 15 ns;
    d_s     <= '0';
    wait for 20 ns;
    reset_s <= '0';
    wait for 20 ns;
    d_s     <= '1';
    wait for 20 ns;
    reset_s <= '1';

    if err_cnt = 0 then
      report "Test Passed!!! #error:"  & integer'image(err_cnt);
    else
      report "Test Failed!!! #error:" & integer'image(err_cnt);
    end if;

    wait;
  end process;

end Behavioral;
