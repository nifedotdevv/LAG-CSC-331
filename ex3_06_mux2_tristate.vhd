-- Example 3.6: 2x1 multiplexer with active-low enable and tri-state output
library ieee;
use ieee.std_logic_1164.all;

entity mux2_tri is
  port (a, b, sel : in std_logic;
        gbar : in std_logic;  -- active low enable
        y : out std_logic);
end mux2_tri;

-- version 1: an if/else inside another if/else
architecture nested_if of mux2_tri is
begin
  process (a, b, sel, gbar)
    variable temp : std_logic;
  begin
    if gbar = '0' then
      if sel = '1' then
        temp := b;
      else
        temp := a;
      end if;
      y <= temp;
    else
      y <= 'Z';  -- disabled, output floats
    end if;
  end process;
end nested_if;

-- version 2: the same thing flattened with elsif
architecture elsif_chain of mux2_tri is
begin
  process (a, b, sel, gbar)
  begin
    if gbar = '1' then
      y <= 'Z';
    elsif sel = '1' then
      y <= b;
    else
      y <= a;
    end if;
  end process;
end elsif_chain;

-- What it does: a 2-to-1 multiplexer whose output can be switched off.
-- When gbar = '1' the output is 'Z' (high impedance, like it is unplugged).
-- When gbar = '0' the output is b if sel = '1', or a if sel = '0'.
-- Main idea: the same logic can be written with nested if/else or with
-- elsif, and both give the same result.
-- Sample: gbar='0', sel='1', a='0', b='1' -> y='1'
--         gbar='1', any a, b, sel         -> y='Z'
