-- Example 3.19: factorial using a while loop
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fact_calc is
  port (
    n      : in  natural range 0 to 10;  -- 10! = 3628800 still fits easily
    result : out natural
  );
end entity fact_calc;

architecture behav of fact_calc is
begin
  -- natural is used for the ports and variables so that * works directly.
  -- With std_logic_vector we would need conversions to unsigned and back.
  compute : process (n)
    variable k   : natural range 0 to 10;
    variable acc : natural;
  begin
    acc := 1;  -- also the answer for 0! and 1!
    k   := n;
    while k > 1 loop
      acc := acc * k;
      k   := k - 1;
    end loop;
    result <= acc;
  end process compute;
end architecture behav;

-- What it does: works out n! = n * (n-1) * ... * 1.
-- The loop multiplies acc by k and counts k down until it reaches 1.
-- When n is 0 or 1 the loop body never runs, so the result stays 1.
-- Main idea: a while loop whose number of passes depends on the input,
-- using the natural type so integer math is easy.
-- Sample: n=5 -> result=120
--         n=0 -> result=1
