library IEEE;
use IEEE.STD_LOGIC_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.finish;

entity universal_shift_reg_tb is
--  Port ( );
end universal_shift_reg_tb;

architecture sim of universal_shift_reg_tb is

  component universal_shift_reg is
    generic(N : natural);
    port(
      clk_i  : in  std_logic;
      rst_i  : in  std_logic;
      op_i   : in  std_logic_vector(1 downto 0);
      load_i : in  std_logic;
      data_i : in  std_logic_vector(N-1 downto 0);
      data_o : out std_logic_vector (N-1 downto 0)
      );
  end component universal_shift_reg;

  constant N : natural:=8;

  signal clk_s    : std_logic;
  signal rst_s    : std_logic;
  signal op_s     : std_logic_vector(1 downto 0);
  signal load_s   : std_logic;
  signal data_i_s : std_logic_vector(N-1 downto 0);
  signal data_o_s : std_logic_vector(N-1 downto 0);

  constant clk_period : time := 10 ns;

  signal is_start : boolean := false;
  signal is_end   : boolean := false;

begin
  uut : universal_shift_reg
    generic map(N => N)
    port map (clk_i  => clk_s,
              rst_i  => rst_s,
              op_i   => op_s,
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
    variable line_v        : line;
    file read_file         : text;
    variable rst_v, load_v : bit;
    variable op_v          : std_logic_vector(1 downto 0);
    variable data_v        : std_logic_vector(7 downto 0);
    variable num_clk_v     : integer;
    variable space_v       : character;
    variable ok_v          : boolean;
  begin
    -- initialize input and variable
    op_s     <= "00";
    rst_s    <= '1';
    load_s   <= '0';
    data_i_s <= x"00";
    is_end   <= false;
    is_start <= false;

    -- open file for reading
    file_open(read_file, "usr_8_in.txt", read_mode);
    while not endfile(read_file) loop
      wait until falling_edge(clk_s);
      readline(read_file, line_v);
      next when line_v'length = 0;      -- skip empty line
      next when line_v(1) = '#';        -- skip comment
      is_start <= true;

      -- a simulation line: 
      -- <rst_i(bit)> <op_i(hex)> <load_i(bit)> <data_i(hex)> <num_clock_wait(int)>
      -- eg: 1 0 0 AB 10

      -- read rst (bit)
      read(line_v, rst_v, ok_v);
      assert ok_v
        report "Read 'rst_i' failed for line: " & line_v.all
        severity failure;

      -- read op (hex)
      read(line_v, space_v, ok_v);      -- empy space
      hread(line_v, op_v, ok_v);
      assert ok_v
        report "Read 'op_i' failed for line: " & line_v.all
        severity failure;

      -- read load (bit)
      read(line_v, space_v, ok_v);      -- empy space
      read(line_v, load_v, ok_v);
      assert ok_v
        report "Read 'load_i' failed for line: " & line_v.all
        severity failure;

      -- read data in (hex)
      read(line_v, space_v, ok_v);      -- empy space
      hread(line_v, data_v, ok_v);
      assert ok_v
        report "Read 'data_i' failed for line: " & line_v.all
        severity failure;

      -- read number of clock cycle to wait for
      read(line_v, space_v, ok_v);      -- empy space
      read(line_v, num_clk_v, ok_v);
      assert ok_v
        report "Read 'num_clk' failed for line: " & line_v.all
        severity failure;

      -- assign input
      op_s     <= to_stdlogicvector(op_v);
      rst_s    <= to_stdulogic(rst_v);
      load_s   <= to_stdulogic(load_v);
      data_i_s <= to_stdlogicvector(data_v);

      -- wait for num_clk before reading new line.
      for i in num_clk_v-1 downto 0 loop
        wait until rising_edge(clk_s);
      end loop;  -- num_clk_v

    end loop;  -- endfile(read_file)
    file_close(read_file);
    is_end <= true;
    wait;
  end process;

  output : process
    file write_file : text;
    variable line_v : line;
    variable data_v : std_logic_vector(7 downto 0);
  begin
    -- open file for writing 
    -- located at <prj_name>/<prj_name>.sim/sim_1/behav/xsim/sim.txt
    file_open(write_file, "sim.txt", write_mode);

    while not is_end loop
      wait until rising_edge(clk_s);
      next when is_start = false;
      data_v := data_o_s;
      write(line_v, data_v, right, 8);
      writeline(write_file, line_v);
    end loop;
    flush(write_file);
    file_close(write_file);
    finish;
  end process;

end architecture;
