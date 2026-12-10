-- Example 3.18: 8-bit logical shift register using loops
library ieee;
use ieee.std_logic_1164.all;

entity shifter8_loops is
  port (start : in std_logic;  -- shifting happens when start goes to '1'
        dir : in std_logic;    -- '0' = shift right, '1' = shift left
        n : in natural;        -- how many single-place shifts to do
        q : out std_logic_vector(7 downto 0));
end shifter8_loops;

architecture shift_beh of shifter8_loops is
begin
  process (start)
    -- starting value of the register (my own choice)
    variable reg : std_logic_vector(7 downto 0) := "11010110";
  begin
    if start = '1' then
      -- outer loop: do the one-place shift n times
      outer : for times in 1 to n loop
        inner : for i in 0 to 6 loop
          if dir = '0' then
            -- shift right: each bit takes the value of the bit to its left
            reg(i) := reg(i + 1);
          else
            -- shift left: go from the top down so a bit is not overwritten
            -- before it has been copied
            reg(7 - i) := reg(6 - i);
          end if;
        end loop inner;
        -- fill the empty end with '0' only after all bits have moved,
        -- otherwise a bit would be wiped before it gets copied
        if dir = '0' then
          reg(7) := '0';
        else
          reg(0) := '0';
        end if;
      end loop outer;
    end if;
    q <= reg;
  end process;
end shift_beh;

-- What it does: holds an 8-bit value (starting at "11010110") and shifts it
-- n places when start goes from '0' to '1'.
-- dir = '0' shifts right, dir = '1' shifts left. The empty end is always
-- filled with '0' (logical shift). n = 0 leaves the value unchanged.
-- Main idea: nested loops; the inner loop moves every bit one place and the
-- outer loop repeats that n times, without using sll/srl or shift_left.
-- Sample: reg="11010110", dir='0', n=2 -> q="00110101"
--         reg="11010110", dir='1', n=3 -> q="10110000"
