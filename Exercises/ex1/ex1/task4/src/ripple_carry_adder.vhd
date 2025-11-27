library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ripple_carry_adder is
  port(
    a_i : in  std_logic_vector(3 downto 0);
    b_i : in  std_logic_vector(3 downto 0);
    c_i : in  std_logic;
    s_o : out std_logic_vector(3 downto 0);
    c_o : out std_logic
    );
end entity ripple_carry_adder;
architecture rtl of ripple_carry_adder is
  component full_adder is
    port(
      a_i : in  std_logic;
      b_i : in  std_logic;
      c_i : in  std_logic;
      s_o : out std_logic;
      c_o : out std_logic
      );
  end component full_adder;

  -- TODO Declaration of internal signals
  -- CSTART


  -- CEND
begin

  -- TODO make use of full_adder and complete the implementation of
  -- 4 bits ripple carry adder
  -- CSTART


  -- CEND

end architecture;
