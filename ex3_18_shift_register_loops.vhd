-- Example 3.18: 8-bit logical shift register using loops
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shifter8_loops is
  port (
    start : in  std_logic;             -- shifting happens on its rising edge
    dir   : in  std_logic;             -- '0' = shift right, '1' = shift left
    n     : in  natural range 0 to 8;  -- how many single-place shifts to do
    q     : out std_logic_vector(7 downto 0)
  );
end entity shifter8_loops;

architecture behav of shifter8_loops is
begin
  shift_proc : process (start)
    -- starting value of the register (my own choice)
    variable reg : std_logic_vector(7 downto 0) := "11010110";
  begin
    if rising_edge(start) then
      -- outer loop: do the one-place shift n times
      for times in 1 to n loop
        if dir = '0' then
          -- shift right: each bit takes the value of the bit to its left,
          -- and the top bit is filled with '0'
          for pos in 0 to 6 loop
            reg(pos) := reg(pos + 1);
          end loop;
          reg(7) := '0';
        else
          -- shift left: go from the top down so we don't overwrite a bit
          -- before it has been copied
          for pos in 7 downto 1 loop
            reg(pos) := reg(pos - 1);
          end loop;
          reg(0) := '0';
        end if;
      end loop;
    end if;
    q <= reg;
  end process shift_proc;
end architecture behav;

-- What it does: holds an 8-bit value (starting at "11010110") and shifts it
-- n places when start goes from '0' to '1'.
-- dir = '0' shifts right, dir = '1' shifts left. The empty end is always
-- filled with '0' (logical shift). n = 0 leaves the value unchanged.
-- Main idea: nested loops; the inner loop moves every bit one place and the
-- outer loop repeats that n times, without using sll/srl or shift_left.
-- Sample: reg="11010110", dir='0', n=2 -> q="00110101"
--         reg="11010110", dir='1', n=3 -> q="10110000"
