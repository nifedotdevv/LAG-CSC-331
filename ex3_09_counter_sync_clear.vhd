-- Example 3.9: 3-bit binary counter with synchronous clear
library ieee;
use ieee.std_logic_1164.all;

entity count3_sclr is
  port (clk, clr : in std_logic;  -- clr is active high
        count : out std_logic_vector(2 downto 0));
end count3_sclr;

architecture count_beh of count3_sclr is
begin
  process (clk)
    -- starts at "101", so the first count we see is "110"
    variable now_val : std_logic_vector(2 downto 0) := "101";
  begin
    if rising_edge(clk) then
      -- clr is checked inside the edge test, so it is synchronous:
      -- raising clr does nothing until the next rising edge
      if clr = '1' then
        now_val := "000";
      else
        -- the case works like a look-up table: current value -> next value
        case now_val is
          when "000" => now_val := "001";
          when "001" => now_val := "010";
          when "010" => now_val := "011";
          when "011" => now_val := "100";
          when "100" => now_val := "101";
          when "101" => now_val := "110";
          when "110" => now_val := "111";
          when "111" => now_val := "000";
          when others => now_val := "000";  -- X or Z bits: restart at 0
        end case;
      end if;
    end if;
    count <= now_val;
  end process;
end count_beh;

-- What it does: counts 0, 1, 2, ..., 7 and then back to 0, one step on
-- every rising edge of clk. It starts from "101", so the first edge gives "110".
-- If clr = '1' at a rising edge the count goes to 0 instead of going up.
-- clr is ignored between edges, which is what "synchronous clear" means.
-- Main idea: a case statement used as a look-up table for the next count.
-- Sample: count="011", clr='0', rising edge -> count="100"
--         count="111", clr='0', rising edge -> count="000"
--         count="101", clr='1', rising edge -> count="000"
