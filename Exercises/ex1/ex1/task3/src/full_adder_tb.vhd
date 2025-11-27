library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity full_adder_tb is
end entity full_adder_tb;

architecture sim of full_adder_tb is
  component full_adder is
    port(
      a_i : in  std_logic;
      b_i : in  std_logic;
      c_i : in  std_logic;
      s_o : out std_logic;
      c_o : out std_logic
      );
  end component full_adder;

  --
  signal a_s  : std_logic;
  signal b_s  : std_logic;
  signal ci_s : std_logic;
  signal co_s : std_logic;
  signal s_s  : std_logic;
begin

  uut : full_adder
    port map(
      a_i => a_s,
      b_i => b_s,
      c_i => ci_s,
      s_o => s_s,
      c_o => co_s
      );

  process
    variable bits_v : unsigned(2 downto 0);
  begin
    for idx in 0 to 7 loop
      bits_v := to_unsigned(idx, bits_v'length);  -- convert interger to 3 bits unsigned.
      a_s    <= bits_v(0);
      b_s    <= bits_v(1);
      ci_s   <= bits_v(2);
      wait for 20ns;
    end loop;
  end process;

end architecture;
