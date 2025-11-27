library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ripple_carry_adder_tb is
end entity ripple_carry_adder_tb;

architecture sim of ripple_carry_adder_tb is
  component ripple_carry_adder is
    port(
      a_i : in  std_logic_vector;
      b_i : in  std_logic_vector;
      c_i : in  std_logic;
      s_o : out std_logic_vector;
      c_o : out std_logic
      );
  end component ripple_carry_adder;

  --
  signal a_s  : std_logic_vector(3 downto 0);
  signal b_s  : std_logic_vector(3 downto 0);
  signal ci_s : std_logic;
  signal co_s : std_logic;
  signal s_s  : std_logic_vector(3 downto 0);
begin

  uut : ripple_carry_adder
    port map(
      a_i => a_s,
      b_i => b_s,
      c_i => ci_s,
      s_o => s_s,
      c_o => co_s
      );

  process
    variable ci_v : std_logic_vector(0 downto 0);
  begin
    for ic in 0 to 1 loop
      for ia in 0 to 15 loop
        for ib in 0 to 15 loop
          a_s  <= std_logic_vector(to_unsigned(ia, a_s'length));
          b_s  <= std_logic_vector(to_unsigned(ib, b_s'length));
          ci_v := std_logic_vector(to_unsigned(ic, 1));
          ci_s <= ci_v(0);
          wait for 20ns;
        end loop;  -- ib
      end loop;  -- ia
    end loop;  -- ic
  end process;

end architecture;
