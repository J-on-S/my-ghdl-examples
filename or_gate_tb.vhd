library ieee;
use ieee.std_logic_1164.all;

entity or_gate_tb is
end entity;

architecture tb of or_gate_tb is

  component or_gate is
    port(
      a : in  std_logic;
      b : in  std_logic;
      q : out std_logic);
  end component;

  signal a_in, b_in, q_out : std_logic;
begin
    DUT : or_gate port map(a_in, b_in, q_out);

    process
    begin
      a_in <= '0';
      b_in <= '0';
      wait for 1 ns;
      assert q_out = '0' report "FAIL: 0 OR 0" severity error;

      a_in <= '0';
      b_in <= '1';
      wait for 1 ns;
      assert q_out = '1' report "FAIL: 0 OR 1" severity error;

      a_in <= '1';
      b_in <= '0';
      wait for 1 ns;
      assert q_out = '1' report "FAIL: 1 OR 0" severity error;

      a_in <= '1';
      b_in <= '1';
      wait for 1 ns;
      assert q_out = '1' report "FAIL: 1 OR 1" severity error;

      -- Wait indefinitely; the process is done.
      wait;
    end process;
end architecture;
