-- Example 3.17: loop-based 4-bit counter with synchronous hold
library ieee;
use ieee.std_logic_1164.all;

entity loop_counter4_hold is
  port (clk, hold : in std_logic;  -- hold = '1' keeps the current count
        q : out std_logic_vector(3 downto 0));
end loop_counter4_hold;

architecture hold_beh of loop_counter4_hold is
begin
  process (clk)
    variable bits : std_logic_vector(3 downto 0) := "0000";
    variable num : integer := 0;
  begin
    if rising_edge(clk) then
      -- bits -> integer
      num := 0;
      to_int : for i in 0 to 3 loop
        if bits(i) = '1' then
          num := num + 2**i;
        end if;
      end loop to_int;

      num := num + 1;

      -- integer -> bits (only 4 bits are kept, so 16 becomes "0000")
      to_bits : for i in 0 to 3 loop
        -- hold is checked at the very start of the loop, before any bit is
        -- written, so exiting here leaves all 4 bits exactly as they were.
        -- It is inside rising_edge, so the hold is synchronous.
        exit when hold = '1';
        if num mod 2 = 1 then
          bits(i) := '1';
        else
          bits(i) := '0';
        end if;
        num := num / 2;
      end loop to_bits;
      q <= bits;
    end if;
  end process;
end hold_beh;

-- What it does: the same loop-based counter as 3.16 with an extra hold input.
-- On each rising edge, if hold = '0' the count goes up by one (15 wraps to 0).
-- If hold = '1' the exit statement leaves the write-back loop before any bit
-- changes, so the count stays the same.
-- Main idea: using exit to stop a loop early based on an input.
-- Sample: q="0100", hold='0', rising edge -> q="0101"
--         q="0100", hold='1', rising edge -> q="0100"
