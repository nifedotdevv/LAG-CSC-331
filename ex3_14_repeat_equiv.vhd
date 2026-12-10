-- Example 3.14: VHDL equivalent of the Verilog repeat loop
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity repeat_count is
  port (
    count_out : out std_logic_vector(4 downto 0)
  );
end entity repeat_count;

architecture sim_only of repeat_count is
begin
  -- Verilog has repeat(32); VHDL does not, so a for loop that runs 32 times
  -- does the same job. Because it uses wait statements it is only for
  -- simulation, it cannot be synthesized.
  ticker : process
    variable c : unsigned(4 downto 0) := (others => '0');
  begin
    for pass in 1 to 32 loop
      count_out <= std_logic_vector(c);
      wait for 100 ns;
      c := c + 1;
    end loop;
    wait;  -- stop here forever once all 32 passes are done
  end process ticker;
end architecture sim_only;

-- What it does: a process that counts from 0 to 31, holding each value
-- for 100 ns, and then stops.
-- There are no inputs; the output just changes with simulation time.
-- Main idea: replacing Verilog's repeat with a VHDL for loop, and using
-- wait for to make time pass inside a loop.
-- Sample: at 0 ns count_out="00000", at 250 ns count_out="00010",
--         at 3100 ns and after count_out="11111"
