library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity full_adder is
  port(
    a_i : in  std_logic;
    b_i : in  std_logic;
    c_i : in  std_logic;
    s_o : out std_logic;
    c_o : out std_logic
    );
end entity full_adder;
architecture rtl of full_adder is
  component half_adder is
    port(
      a_i : in  std_logic;
      b_i : in  std_logic;
      s_o : out std_logic;
      c_o : out std_logic
      );
  end component half_adder;

  -- TODO Declaration of internal signals
  -- CSTART


  -- CEND
begin

  -- TODO make use of half_adder and comple the implementation of a full adder
  -- CSTART


  -- CEND

end architecture;
