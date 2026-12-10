-- Example 3.16: 4-bit synchronous up counter built with loops
library ieee;
use ieee.std_logic_1164.all;

entity loop_counter4 is
  port (clk, clr : in std_logic;  -- clr is active high and synchronous
        q : out std_logic_vector(3 downto 0));
end loop_counter4;

architecture cnt_beh of loop_counter4 is
begin
  -- This is NOT the efficient way to make a counter. It is done with loops
  -- just for practice.
  process (clk)
    variable bits : std_logic_vector(3 downto 0) := "0000";
    variable num : integer := 0;
  begin
    if rising_edge(clk) then
      if clr = '0' then
        -- step 1: bits -> integer, adding the weight of each '1' bit
        num := 0;
        to_int : for i in 0 to 3 loop
          if bits(i) = '1' then
            num := num + 2**i;
          end if;
        end loop to_int;

        -- step 2: add one
        num := num + 1;

        -- step 3: integer -> bits. The remainder of each divide by 2 gives
        -- the next bit, starting from bit 0. Only 4 bits are kept, so 16
        -- turns into "0000" by itself.
        to_bits : for i in 0 to 3 loop
          if num mod 2 = 1 then
            bits(i) := '1';
          else
            bits(i) := '0';
          end if;
          num := num / 2;
        end loop to_bits;
      else
        bits := "0000";
      end if;
      q <= bits;
    end if;
  end process;
end cnt_beh;

-- What it does: a 4-bit counter that goes 0, 1, ..., 15, 0, ... with one
-- step on every rising edge of clk. If clr = '1' at an edge it goes to 0.
-- On each edge the current bits are turned into an integer with a loop,
-- 1 is added, and a second loop turns the number back into bits.
-- Main idea: practice with for loops, mod and integer division.
-- Sample: q="0111", clr='0', rising edge -> q="1000"
--         q="1111", clr='0', rising edge -> q="0000"
--         q="0101", clr='1', rising edge -> q="0000"
