library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity gray_cnt is
  generic(
    N : in natural := 4);
  port(
    clk_i : in  std_logic;
    rst_i : in  std_logic;
    q_o   : out std_logic_vector(N-1 downto 0));
end entity gray_cnt;
architecture rtl of gray_cnt is
  -- TODO Define internal signals when needed.
  -- CSTART


  -- CEND

begin

  -- TODO complete VHDL implementation of gray counter
  -- CSTART


  -- CEND

end architecture;
