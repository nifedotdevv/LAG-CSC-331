-- Example 3.7: the case statement
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity case_pick4 is
  port (
    sel : in  std_logic_vector(1 downto 0);
    i0  : in  std_logic;
    i1  : in  std_logic;
    i2  : in  std_logic;
    i3  : in  std_logic;
    o   : out std_logic
  );
end entity case_pick4;

architecture behav of case_pick4 is
begin
  pick : process (sel, i0, i1, i2, i3)
  begin
    case sel is
      when "00"   => o <= i0;
      when "01"   => o <= i1;
      when "10"   => o <= i2;
      -- std_logic has values like 'X' and 'Z' too, so "others" is needed to
      -- cover every possible sel. "11" lands here as well.
      when others => o <= i3;
    end case;
  end process pick;
end architecture behav;

-- What it does: a 4-to-1 multiplexer written with a case statement.
-- The 2-bit sel chooses which input goes to o: 00 -> i0, 01 -> i1,
-- 10 -> i2, and anything else (normally 11) -> i3.
-- Main idea: case compares one expression against several fixed values,
-- and every possible value must be covered, which is why we use others.
-- Sample: sel="10", i2='1' -> o='1'
--         sel="11", i3='0' -> o='0'
