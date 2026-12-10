-- Example 3.5: D-latch using variables vs. signals
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dlatch_cmp is
  port (
    d  : in  std_logic;
    en : in  std_logic;
    q  : out std_logic;
    qn : out std_logic
  );
end entity dlatch_cmp;

-- (a) correct version: uses a variable
architecture with_variable of dlatch_cmp is
begin
  latch_v : process (d, en)
    variable stored : std_logic := '0';
  begin
    if en = '1' then
      -- a variable changes right away, so "not stored" already sees the new d
      stored := d;
      q  <= stored;
      qn <= not stored;
    end if;
    -- no else: when en = '0' q and qn are not assigned, so they hold
  end process latch_v;
end architecture with_variable;

-- (b) WRONG ON PURPOSE: uses signal assignments, like the book's buggy one
architecture with_signal of dlatch_cmp is
  -- q is an out port, so we keep an internal copy that we are allowed to read
  signal q_int : std_logic := '0';
begin
  latch_s : process (d, en)
  begin
    if en = '1' then
      q_int <= d;
      -- BUG: q_int does not get the new value until the process finishes,
      -- so "not q_int" here uses the OLD q. qn ends up one step behind and
      -- can be equal to q. q_int is also not in the sensitivity list, so the
      -- process does not run again to fix qn.
      qn <= not q_int;
    end if;
  end process latch_s;

  q <= q_int;
end architecture with_signal;

-- What it does: two versions of a D-latch with outputs q and qn.
-- When en = '1', q should follow d and qn should be its opposite. When
-- en = '0', both outputs keep their last values.
-- Main idea: variables update immediately but signals update only after the
-- process suspends. Version (a) works; version (b) shows the mistake.
-- Sample (a): q='0', en='1', d='1' -> q='1', qn='0'
-- Sample (b): q='0', en='1', d='1' -> q='1', qn='1' (qn used the old q = '0')
