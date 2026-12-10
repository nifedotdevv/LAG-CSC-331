-- Example 3.10B: human blood type using characters and strings
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity blood_chars is
  port (
    from_dad : in  character;        -- 'A', 'B' or 'O'
    from_mom : in  character;        -- 'A', 'B' or 'O'
    btype    : out string(1 to 2)    -- "A ", "B ", "AB", "O " or "??"
  );
end entity blood_chars;

architecture behav of blood_chars is
begin
  name_type : process (from_dad, from_mom)
    -- declared with a fixed size so it can be used in a case statement
    variable pair : string(1 to 2);
  begin
    pair := from_dad & from_mom;
    case pair is
      when "AA" | "AO" | "OA" => btype <= "A ";
      when "BB" | "BO" | "OB" => btype <= "B ";
      when "AB" | "BA"        => btype <= "AB";
      when "OO"               => btype <= "O ";
      when others             => btype <= "??";  -- any other letter
    end case;
  end process name_type;
end architecture behav;

-- What it does: the same blood-type logic as 3.10A, but readable letters
-- are used instead of bit codes.
-- The two allele characters are joined into a 2-character string and a
-- case statement turns it into the blood type name. Every result is 2
-- characters long, so single letters get a space after them.
-- Main idea: VHDL can use character and string types, not just bits.
-- Sample: from_dad='O', from_mom='B' -> btype="B "
--         from_dad='A', from_mom='X' -> btype="??"
