-- Example 3.11: 4-bit priority encoder using a matching case
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity prio_enc4 is
  port (
    req  : in  std_logic_vector(3 downto 0);
    addr : out std_logic_vector(3 downto 0)
  );
end entity prio_enc4;

architecture behav of prio_enc4 is
begin
  -- The book uses Verilog casex here. VHDL has no casex, so this uses the
  -- VHDL-2008 "case?" where '-' means "don't care". An if/elsif chain that
  -- checks req(0) first, then req(1), and so on would also work.
  encode : process (req)
  begin
    case? req is
      when "---1" => addr <= "0001";  -- bit 0 set: highest priority
      when "--10" => addr <= "0010";
      when "-100" => addr <= "0100";
      when "1000" => addr <= "1000";  -- bit 3 only: lowest priority
      when others => addr <= "0000";  -- nothing requested
    end case?;
  end process encode;
end architecture behav;

-- What it does: looks at four request lines and reports the one with the
-- highest priority as a one-hot code. Bit 0 has the highest priority.
-- The lowest '1' bit in req decides the output; bits above it do not matter.
-- If no bit is set, addr is "0000".
-- Main idea: matching case with don't-care bits, the VHDL version of casex.
-- Sample: req="1010" -> addr="0010"
--         req="0111" -> addr="0001"
--         req="0000" -> addr="0000"
