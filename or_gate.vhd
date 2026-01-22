library ieee;
use ieee.std_logic_1164.all;

entity or_gate is
  port(
    a : in  std_logic;
    b : in  std_logic;
    q : out std_logic);
end entity;

architecture rtl of or_gate is
-- signals and components go here
begin

  -- process(SENSITIVITY_LIST)
  --    Here SENSITIVITY_LIST is "a, b"
  --    When a or b change,
  --      q gets re-assigned "a or b"
  process(a, b)
  begin
    q <= a or b;
  end process;

end architecture;

