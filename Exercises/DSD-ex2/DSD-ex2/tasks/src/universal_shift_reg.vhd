library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity universal_shift_reg is
  generic(N : natural:=8);
  port (
    clk_i  : in  std_logic;
    rst_i  : in  std_logic;
    op_i   : in  std_logic_vector(1 downto 0);
    load_i : in  std_logic;
    data_i : in  std_logic_vector (N-1 downto 0);
    data_o : out std_logic_vector (N-1 downto 0));
end universal_shift_reg;

architecture sim of universal_shift_reg is

  -- TODO Define internal signals when needed.
  -- CSTART


  -- CEND
begin

  -- TODO complete VHDL implementation of universal shift register
  -- CSTART


  -- CEND
end architecture;
