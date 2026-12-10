-- Example 3.5: D-latch using variables vs. signals
library ieee;
use ieee.std_logic_1164.all;

entity dlatch_cmp is
  port (d, en : in std_logic;
        q : buffer std_logic := '0';  -- buffer so q can also be read inside
        qn : out std_logic);
end dlatch_cmp;

-- (a) correct version: uses variables
architecture with_variable of dlatch_cmp is
begin
  process (d, en)
    variable v_q : std_logic := '0';
    variable v_qn : std_logic := '1';
  begin
    if en = '1' then
      v_q := d;
      -- a variable changes right away, so this already sees the new d
      v_qn := not v_q;
    end if;
    -- no else: when en = '0' the variables keep their old values
    q <= v_q;
    qn <= v_qn;
  end process;
end with_variable;

-- (b) WRONG ON PURPOSE: uses signal assignments, like the book's buggy one
architecture with_signal of dlatch_cmp is
begin
  process (d, en)
  begin
    if en = '1' then
      q <= d;
      -- BUG: q does not get the new value until the process finishes,
      -- so "not q" here uses the OLD q. qn ends up one step behind and
      -- can be equal to q.
      qn <= not q;
    end if;
  end process;
end with_signal;

-- What it does: two versions of a D-latch with outputs q and qn.
-- When en = '1', q should follow d and qn should be its opposite. When
-- en = '0', both outputs keep their last values.
-- Main idea: variables update immediately but signals update only after the
-- process suspends. Version (a) works; version (b) shows the mistake.
-- Sample (a): q='0', en='1', d='1' -> q='1', qn='0'
-- Sample (b): q='0', en='1', d='1' -> q='1', qn='1' (qn used the old q = '0')
