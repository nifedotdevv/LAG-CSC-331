-- Example 3.7: the case statement
library ieee;
use ieee.std_logic_1164.all;

entity case_pick4 is
  port (sel : in std_logic_vector(1 downto 0);
        i0, i1, i2, i3 : in std_logic;
        o : out std_logic);
end case_pick4;

architecture pick_beh of case_pick4 is
begin
  process (sel, i0, i1, i2, i3)
    variable temp : std_logic;
  begin
    case sel is
      when "00" => temp := i0;
      when "01" => temp := i1;
      when "10" => temp := i2;
      -- "11" lands here, and so do odd values like "XX" or "ZZ"
      when others => temp := i3;
    end case;
    o <= temp;
  end process;
end pick_beh;

-- What it does: a 4-to-1 selector controlled by a 2-bit sel.
-- sel = "00" picks i0, "01" picks i1, "10" picks i2, anything else picks i3.
-- Main idea: case compares sel against each choice. Unlike if/elsif, all
-- the choices have equal priority, and "when others" covers what is left.
-- Sample: sel="10", i2='1' -> o='1'
--         sel="11", i3='0' -> o='0'
