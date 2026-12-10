-- Example 3.13: while loop
library ieee;
use ieee.std_logic_1164.all;

entity while_mult is
  port (x : in natural;  -- keep x small (about 10 or less) so z fits
        z : out natural);
end while_mult;

architecture mult_beh of while_mult is
begin
  process (x)
    variable i, prod : natural;
  begin
    i := 0;
    prod := 1;
    while i < x loop
      i := i + 1;
      prod := prod * i;
    end loop;
    z <= prod;
  end process;
end mult_beh;

-- What it does: keeps a counter and a product. While the counter is below
-- x it adds 1 to the counter and multiplies the product by it.
-- So z ends up as 1 * 2 * ... * x, and z = 1 when x = 0.
-- Main idea: a while loop runs as long as its condition is true, and the
-- number of passes depends on the input, unlike a fixed for loop.
-- Sample: x=4 -> z=24
--         x=0 -> z=1
