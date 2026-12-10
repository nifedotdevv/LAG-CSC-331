-- Example 3.10A: human blood type using bit vectors
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity blood_bits is
  port (
    allele_f : in  std_logic_vector(1 downto 0);  -- from father: A="00", B="01", O="10"
    allele_m : in  std_logic_vector(1 downto 0);  -- from mother, same coding
    pheno    : out std_logic_vector(2 downto 0)   -- A="000", B="001", AB="010", O="011", bad="111"
  );
end entity blood_bits;

architecture behav of blood_bits is
begin
  find_type : process (allele_f, allele_m)
    variable geno : std_logic_vector(3 downto 0);
  begin
    -- father's 2 bits on the left, mother's 2 bits on the right
    geno := allele_f & allele_m;
    case geno is
      -- A with A, or A with O: A is dominant over O
      when "0000" | "0010" | "1000" =>
        pheno <= "000";
        report "phenotype is A";
      -- B with B, or B with O: B is dominant over O
      when "0101" | "0110" | "1001" =>
        pheno <= "001";
        report "phenotype is B";
      -- one A and one B: neither wins, so we get AB
      when "0001" | "0100" =>
        pheno <= "010";
        report "phenotype is AB";
      -- O only shows up when both alleles are O
      when "1010" =>
        pheno <= "011";
        report "phenotype is O";
      -- "11" is not a real allele code, and X/Z values also end up here
      when others =>
        pheno <= "111";
        report "illegal genotype";
    end case;
  end process find_type;
end architecture behav;

-- What it does: works out a person's blood type (phenotype) from the two
-- alleles they got from their parents.
-- The two 2-bit alleles are joined into a 4-bit genotype and a case picks
-- the 3-bit phenotype. A and B beat O, A with B gives AB, O with O gives O.
-- Any unused code like "11" gives the illegal value "111".
-- Main idea: using case on a concatenated vector, plus report for messages.
-- Sample: allele_f="00" (A), allele_m="10" (O) -> pheno="000" (A)
--         allele_f="01" (B), allele_m="00" (A) -> pheno="010" (AB)
