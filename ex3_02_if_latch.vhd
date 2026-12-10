-- Example 3.2: if statement without else (latch)
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity latch_no_else is
  port (
    clk  : in  std_logic;
    s1   : in  std_logic;
    dout : out std_logic
  );
end entity latch_no_else;

architecture behav of latch_no_else is
begin
  grab : process (clk, s1)
  begin
    if clk = '1' then
      dout <= s1;
    end if;
    -- there is no else here on purpose. When clk = '0' nothing is assigned,
    -- so dout has to keep its old value, and that is what makes a latch.
  end process grab;
end architecture behav;

-- What it does: a level-sensitive latch.
-- While clk = '1' the output follows s1. When clk goes to '0' the output
-- freezes at whatever s1 was just before.
-- Main idea: leaving out the else means the signal is not assigned on some
-- paths, so the tool has to add memory (a latch) to hold the value.
-- Sample: clk='1', s1='1' -> dout='1'
--         then clk='0', s1='0' -> dout stays '1'
