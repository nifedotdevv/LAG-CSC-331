-- Example 3.11: 4-bit priority encoder
library ieee;
use ieee.std_logic_1164.all;

entity prio_enc4 is
  port (req : in std_logic_vector(3 downto 0);
        addr : out std_logic_vector(3 downto 0));
end prio_enc4;

architecture enc_beh of prio_enc4 is
begin
  -- The book writes this in Verilog with casex (don't-care bits). A plain
  -- VHDL case has no don't-cares, so an if/elsif chain is used instead:
  -- checking bit 0 first gives it the highest priority. (VHDL-2008 also
  -- has a "case?" statement that could do it.)
  process (req)
  begin
    if req(0) = '1' then
      addr <= "0001";  -- xxx1
    elsif req(1) = '1' then
      addr <= "0010";  -- xx10
    elsif req(2) = '1' then
      addr <= "0100";  -- x100
    elsif req(3) = '1' then
      addr <= "1000";  -- 1000
    else
      addr <= "0000";  -- nothing requested
    end if;
  end process;
end enc_beh;

-- What it does: looks at four request lines and reports the one with the
-- highest priority as a one-hot code. Bit 0 has the highest priority.
-- The lowest '1' bit in req decides the output; bits above it do not matter.
-- If no bit is set, addr is "0000".
-- Main idea: an if/elsif chain gives priority, doing the job of Verilog casex.
-- Sample: req="1010" -> addr="0010"
--         req="0111" -> addr="0001"
--         req="0000" -> addr="0000"
