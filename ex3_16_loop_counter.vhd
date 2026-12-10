-- Example 3.16: 4-bit synchronous up counter built with loops
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity loop_counter4 is
  port (
    clk : in  std_logic;
    q   : out std_logic_vector(3 downto 0)
  );
end entity loop_counter4;

architecture behav of loop_counter4 is
begin
  -- This is NOT the efficient way to make a counter (cnt + 1 on an unsigned
  -- would do it in one line). It is done with loops just for practice.
  tick : process (clk)
    variable bits : std_logic_vector(3 downto 0) := "0000";
    variable num  : natural range 0 to 15;
  begin
    if rising_edge(clk) then
      -- step 1: bits -> integer, adding the weight of each '1' bit
      num := 0;
      for b in 0 to 3 loop
        if bits(b) = '1' then
          num := num + 2**b;
        end if;
      end loop;

      -- step 2: add one, going back to 0 after 15
      if num = 15 then
        num := 0;
      else
        num := num + 1;
      end if;

      -- step 3: integer -> bits. The remainder of each divide by 2 gives
      -- the next bit, starting from bit 0.
      for b in 0 to 3 loop
        if num mod 2 = 1 then
          bits(b) := '1';
        else
          bits(b) := '0';
        end if;
        num := num / 2;
      end loop;
    end if;
    q <= bits;
  end process tick;
end architecture behav;

-- What it does: a 4-bit counter that goes 0, 1, ..., 15, 0, ... with one
-- step on every rising edge of clk.
-- On each edge the current bits are turned into an integer with a loop,
-- 1 is added, and a second loop turns the number back into bits.
-- Main idea: practice with for loops, mod and integer division.
-- Sample: q="0111", rising edge -> q="1000"
--         q="1111", rising edge -> q="0000"
