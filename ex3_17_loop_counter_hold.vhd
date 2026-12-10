-- Example 3.17: loop-based 4-bit counter with synchronous hold
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity loop_counter4_hold is
  port (
    clk  : in  std_logic;
    hold : in  std_logic;  -- '1' = keep the current count
    q    : out std_logic_vector(3 downto 0)
  );
end entity loop_counter4_hold;

architecture behav of loop_counter4_hold is
begin
  tick : process (clk)
    variable bits : std_logic_vector(3 downto 0) := "0000";
    variable num  : natural range 0 to 15;
  begin
    if rising_edge(clk) then
      -- bits -> integer
      num := 0;
      for b in 0 to 3 loop
        if bits(b) = '1' then
          num := num + 2**b;
        end if;
      end loop;

      -- add one with wrap around
      if num = 15 then
        num := 0;
      else
        num := num + 1;
      end if;

      -- integer -> bits
      for b in 0 to 3 loop
        -- hold is checked at the very start of the loop, before any bit is
        -- written, so exiting here leaves all 4 bits exactly as they were.
        -- It is inside rising_edge, so the hold is synchronous.
        exit when hold = '1';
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

-- What it does: the same loop-based counter as 3.16 with an extra hold input.
-- On each rising edge, if hold = '0' the count goes up by one (15 wraps to 0).
-- If hold = '1' the exit statement leaves the write-back loop before any bit
-- changes, so the count stays the same.
-- Main idea: using exit to stop a loop early based on an input.
-- Sample: q="0100", hold='0', rising edge -> q="0101"
--         q="0100", hold='1', rising edge -> q="0100"
