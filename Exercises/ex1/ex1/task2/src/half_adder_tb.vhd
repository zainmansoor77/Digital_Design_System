library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity half_adder_tb is
end entity half_adder_tb;

architecture sim of half_adder_tb is

  component half_adder is
    port(
      a_i : in  std_logic;
      b_i : in  std_logic;
      s_o : out std_logic;
      c_o : out std_logic
      );
  end component half_adder;

  -- Definition of internal signals
  signal a_s : std_logic;
  signal b_s : std_logic;
  signal c_s : std_logic;
  signal s_s : std_logic;
begin
  -- TODO add an instance of half_adder and make a proper port map
  -- by making use of predefined internal signals.
  -- CSTART 


  -- CEND

  process
  begin
    -- TODO stimulate input signals.
    -- CSTART


    -- CEND
  end process;

end architecture;

