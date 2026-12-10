-- Example 3.13: while loop
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity while_mult is
  port (
    x : in  natural range 0 to 10;  -- kept small so the result fits
    z : out natural
  );
end entity while_mult;

architecture behav of while_mult is
begin
  calc : process (x)
    variable cnt  : natural range 0 to 10;
    variable prod : natural;
  begin
    cnt  := 0;
    prod := 1;
    while cnt < x loop
      cnt  := cnt + 1;
      prod := prod * cnt;
    end loop;
    z <= prod;
  end process calc;
end architecture behav;

-- What it does: keeps a counter and a product. While the counter is below
-- x it adds 1 to the counter and multiplies the product by it.
-- So z ends up as 1 * 2 * ... * x, and z = 1 when x = 0.
-- Main idea: a while loop runs as long as its condition is true, and the
-- number of passes depends on the input, unlike a fixed for loop.
-- Sample: x=4 -> z=24
--         x=0 -> z=1
