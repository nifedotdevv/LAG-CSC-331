-- Example 3.3: the elsif form of the if statement
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity elsif_demo is
  port (
    cond_a : in  std_logic;
    cond_b : in  std_logic;
    in_x   : in  std_logic;
    in_y   : in  std_logic;
    in_z   : in  std_logic;
    result : out std_logic
  );
end entity elsif_demo;

architecture behav of elsif_demo is
begin
  decide : process (cond_a, cond_b, in_x, in_y, in_z)
  begin
    if cond_a = '1' then
      result <= in_x;
    elsif cond_b = '1' then
      -- only checked when cond_a is not '1'
      result <= in_y;
    else
      result <= in_z;
    end if;
  end process decide;
end architecture behav;

-- What it does: shows the general shape if / elsif / else with two
-- conditions and three possible outcomes.
-- cond_a is checked first. If it is '1', result = in_x. If not, cond_b is
-- checked and result = in_y when it is '1'. If neither is '1', result = in_z.
-- Main idea: elsif lets you chain conditions, and the first true one wins.
-- Sample: cond_a='0', cond_b='1', in_y='1' -> result='1'
--         cond_a='0', cond_b='0', in_z='0' -> result='0'
