-- Example 3.8: positive edge-triggered JK flip-flop using case
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity jk_ff is
  port (
    clk : in  std_logic;
    j   : in  std_logic;
    k   : in  std_logic;
    q   : out std_logic;
    qn  : out std_logic
  );
end entity jk_ff;

architecture behav of jk_ff is
begin
  jk_proc : process (clk)
    variable state : std_logic := '0';
    variable jk    : std_logic_vector(1 downto 0);
  begin
    if rising_edge(clk) then
      -- join j and k into one 2-bit value so one case can handle all four
      jk := j & k;
      case jk is
        when "00"   => null;              -- hold
        when "01"   => state := '0';      -- reset
        when "10"   => state := '1';      -- set
        when "11"   => state := not state; -- toggle
        when others => null;              -- X, Z etc: just keep the value
      end case;
    end if;
    q  <= state;
    qn <= not state;
  end process jk_proc;
end architecture behav;

-- What it does: a JK flip-flop that only changes on the rising clock edge.
-- On each edge: JK=00 keeps q, 01 clears q to '0', 10 sets q to '1', and
-- 11 flips q. qn is always the opposite of q.
-- Main idea: concatenating j and k with & and using case on the result
-- gives a neat way to list every row of the JK truth table.
-- Sample: q='0', j='1', k='0', rising edge -> q='1', qn='0'
--         q='1', j='1', k='1', rising edge -> q='0', qn='1'
