-- Example 3.19: factorial using a while loop
library ieee;
use ieee.std_logic_1164.all;

entity fact_calc is
  port (n : in natural;  -- keep n small (10 or less) so the result fits
        result : out natural);
end fact_calc;

architecture fact_beh of fact_calc is
begin
  -- natural is used for the ports and variables so that * works directly.
  -- With std_logic_vector we would need to convert to numbers first.
  process (n)
    variable k, acc : natural;
  begin
    acc := 1;  -- also the answer for 0!
    k := 0;
    while k < n loop
      k := k + 1;
      acc := acc * k;
    end loop;
    result <= acc;
  end process;
end fact_beh;

-- What it does: works out n! = 1 * 2 * ... * n.
-- The loop counts k up from 1 to n and multiplies acc by k each time.
-- When n is 0 the loop body never runs, so the result stays 1.
-- Main idea: a while loop whose number of passes depends on the input,
-- using the natural type so integer math is easy.
-- Sample: n=5 -> result=120
--         n=0 -> result=1
