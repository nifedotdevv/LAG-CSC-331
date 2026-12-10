-- Example 3.15: next and exit in a loop
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity next_exit_demo is
  port (
    skip_bits : in  std_logic_vector(2 downto 0);  -- '1' = skip this pass
    stop_bits : in  std_logic_vector(2 downto 0);  -- '1' = leave the loop here
    done_cnt  : out natural range 0 to 3           -- passes that ran to the end
  );
end entity next_exit_demo;

architecture behav of next_exit_demo is
begin
  walk : process (skip_bits, stop_bits)
    variable ran : natural range 0 to 3;
  begin
    ran := 0;
    for i in 0 to 2 loop
      exit when stop_bits(i) = '1';  -- jump out of the whole loop
      next when skip_bits(i) = '1';  -- jump to the next value of i
      ran := ran + 1;                -- only reached if neither fired
    end loop;
    done_cnt <= ran;
  end process walk;
end architecture behav;

-- What it does: loops i = 0, 1, 2 and counts how many passes reach the
-- last line of the loop body.
-- If stop_bits(i) is '1' the loop ends right there. Otherwise, if
-- skip_bits(i) is '1', that pass is skipped but the loop carries on.
-- Main idea: next skips the rest of one pass, exit ends the loop early.
-- Sample: skip_bits="010", stop_bits="000" -> done_cnt=2 (i=1 skipped)
--         skip_bits="000", stop_bits="100" -> done_cnt=2 (stopped at i=2)
--         skip_bits="000", stop_bits="001" -> done_cnt=0
