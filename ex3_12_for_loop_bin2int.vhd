-- Example 3.12: for loop (binary to integer)
library ieee;
use ieee.std_logic_1164.all;

entity bin3_to_int is
  port (bin_in : in std_logic_vector(2 downto 0);
        int_out : out integer);
end bin3_to_int;

architecture conv_beh of bin3_to_int is
begin
  process (bin_in)
    variable total : integer;
  begin
    total := 0;  -- has to be reset every time the process runs
    for i in 0 to 2 loop
      if bin_in(i) = '1' then
        total := total + 2**i;
      end if;
    end loop;
    int_out <= total;
  end process;
end conv_beh;

-- What it does: turns a 3-bit binary number into an integer from 0 to 7.
-- The loop visits bit 0, 1 and 2. Every bit that is '1' adds its weight
-- (1, 2 or 4) to the total.
-- Main idea: a for loop with a fixed range, and a variable used as a
-- running sum.
-- Sample: bin_in="101" -> int_out=5
--         bin_in="011" -> int_out=3
