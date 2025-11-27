library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity johnson_cnt is
  generic(
    N : in natural := 4
    );
  port(
    clk_i : in  std_logic;
    rst_i : in  std_logic;
    q_o   : out std_logic_vector(N-1 downto 0)
    );
end entity johnson_cnt;
architecture rtl of johnson_cnt is
  -- TODO Define internal signals when needed.
  -- CSTART


  -- CEND

begin

  -- TODO complete VHDL implementation of johnson counter
  -- CSTART


  -- CEND

end architecture;
