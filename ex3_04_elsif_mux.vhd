-- Example 3.4: implementing the elsif form
library ieee;
use ieee.std_logic_1164.all;

entity elsif_select is
  port (sig1, sig2 : in std_logic;
        s1, s2, s3 : in std_logic;
        pout : out std_logic);
end elsif_select;

architecture sel_beh of elsif_select is
begin
  process (sig1, sig2, s1, s2, s3)
    variable temp : std_logic;
  begin
    if sig1 = '1' then
      temp := s1;
    elsif sig2 = '1' then
      temp := s2;
    else
      temp := s3;
    end if;
    pout <= temp;
  end process;
end sel_beh;

-- What it does: a small priority selector.
-- If sig1 = '1' the output is s1, no matter what sig2 is. Only when sig1
-- is not '1' do we look at sig2: '1' gives s2, otherwise we get s3.
-- Main idea: in an if/elsif chain the first condition has the highest
-- priority, so the order you write the conditions in matters.
-- Sample: sig1='1', sig2='1', s1='0', s2='1' -> pout='0' (sig1 wins)
--         sig1='0', sig2='0', s3='1'         -> pout='1'
