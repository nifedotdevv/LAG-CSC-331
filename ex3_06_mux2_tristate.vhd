-- Example 3.6: 2x1 multiplexer with active-low enable and tri-state output
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux2_tri is
  port (
    a    : in  std_logic;
    b    : in  std_logic;
    sel  : in  std_logic;
    gbar : in  std_logic;  -- active low enable
    y    : out std_logic
  );
end entity mux2_tri;

-- version 1: an if/else inside another if/else
architecture nested_if of mux2_tri is
begin
  mux_n : process (a, b, sel, gbar)
  begin
    if gbar = '1' then
      y <= 'Z';  -- disabled, output floats
    else
      if sel = '1' then
        y <= b;
      else
        y <= a;
      end if;
    end if;
  end process mux_n;
end architecture nested_if;

-- version 2: the same thing flattened with elsif
architecture elsif_chain of mux2_tri is
begin
  mux_e : process (a, b, sel, gbar)
  begin
    if gbar = '1' then
      y <= 'Z';
    elsif sel = '1' then
      y <= b;
    else
      y <= a;
    end if;
  end process mux_e;
end architecture elsif_chain;

-- What it does: a 2-to-1 mux whose output can be switched off.
-- gbar = '1' turns the mux off and y becomes high impedance 'Z'.
-- With gbar = '0', sel picks the input: sel = '1' gives b, sel = '0' gives a.
-- Main idea: the same logic can be written with nested ifs or with elsif;
-- both architectures behave the same.
-- Sample: gbar='1'                  -> y='Z'
--         gbar='0', sel='1', b='1' -> y='1'
