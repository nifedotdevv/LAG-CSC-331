-- Example 3.8: positive edge-triggered JK flip-flop using case
library ieee;
use ieee.std_logic_1164.all;

entity jk_ff is
  port (clk, j, k : in std_logic;
        q, qn : out std_logic);
end jk_ff;

architecture jk_beh of jk_ff is
begin
  process (clk)
    variable state : std_logic := '0';
    variable jk : std_logic_vector(1 downto 0);
  begin
    if rising_edge(clk) then
      -- join j and k into one 2-bit value so one case can handle all four
      jk := j & k;
      case jk is
        when "00" => state := state;      -- hold
        when "01" => state := '0';        -- reset
        when "10" => state := '1';        -- set
        when "11" => state := not state;  -- toggle
        when others => state := state;    -- X, Z etc: just keep the value
      end case;
      q <= state;
      qn <= not state;
    end if;
  end process;
end jk_beh;

-- What it does: a JK flip-flop that only changes on a rising clock edge.
-- jk = "00" keeps q, "01" makes q = '0', "10" makes q = '1', and "11"
-- flips q. qn is always the opposite of q.
-- Main idea: using case on the concatenation j & k to pick the action.
-- Sample: q='0', j='1', k='0', rising edge -> q='1', qn='0'
--         q='1', j='1', k='1', rising edge -> q='0', qn='1'
