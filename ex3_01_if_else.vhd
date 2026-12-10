-- Example 3.1: if statement with else
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pick_by_clk is
  port (
    clk  : in  std_logic;
    s1   : in  std_logic;
    s2   : in  std_logic;
    dout : out std_logic
  );
end entity pick_by_clk;

architecture behav of pick_by_clk is
begin
  choose : process (clk, s1, s2)
    variable picked : std_logic;
  begin
    if clk = '1' then
      picked := s1;
    else
      picked := s2;
    end if;
    -- both branches give picked a value, so nothing is remembered (no latch)
    dout <= picked;
  end process choose;
end architecture behav;

-- What it does: a simple 2-to-1 selector where clk acts as the select line.
-- When clk = '1' the output copies s1, when clk = '0' it copies s2.
-- Because the if has an else, every path gives the output a value, so the
-- circuit is purely combinational and has no memory.
-- Main idea: a basic if/else inside a process, with a variable as a temp.
-- Sample: clk='1', s1='0', s2='1' -> dout='0'
--         clk='0', s1='0', s2='1' -> dout='1'
