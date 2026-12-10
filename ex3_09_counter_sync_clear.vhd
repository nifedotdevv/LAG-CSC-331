-- Example 3.9: 3-bit binary counter with synchronous clear
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity count3_sclr is
  port (
    clk   : in  std_logic;
    clr   : in  std_logic;  -- active high, only acts on a clock edge
    count : out std_logic_vector(2 downto 0)
  );
end entity count3_sclr;

architecture behav of count3_sclr is
  signal cnt_reg : unsigned(2 downto 0) := (others => '0');
begin
  counting : process (clk)
  begin
    if rising_edge(clk) then
      -- clr is checked inside the edge test, so it is synchronous:
      -- raising clr does nothing until the next rising edge
      if clr = '1' then
        cnt_reg <= (others => '0');
      else
        cnt_reg <= cnt_reg + 1;  -- 3-bit unsigned, so 7 + 1 wraps to 0
      end if;
    end if;
  end process counting;

  count <= std_logic_vector(cnt_reg);
end architecture behav;

-- What it does: counts 0, 1, 2, ..., 7 and then back to 0, one step on
-- every rising edge of clk.
-- If clr = '1' at a rising edge the count goes to 0 instead of going up.
-- clr is ignored between edges, which is what "synchronous clear" means.
-- Main idea: a clocked process with the reset placed inside rising_edge.
-- Sample: count="011", clr='0', rising edge -> count="100"
--         count="111", clr='0', rising edge -> count="000"
--         count="101", clr='1', rising edge -> count="000"
