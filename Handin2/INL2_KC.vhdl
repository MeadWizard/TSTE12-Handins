LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL2_KC IS

    port (
		A : in bit_vector(5 downto 3);  
		B : in bit_vector(3 downto 1);
        C : in bit;
        Y : out bit_vector(1 to 4) 
	);

END ENTITY INL2_KC;

-- Behaviour should be an adder that adds A B and C which are 3-bit-inputs.

ARCHITECTURE KC OF INL2_KC IS

    signal ia : unsigned(2 downto 0);
    signal ib : unsigned(2 downto 0);
    signal ic : unsigned(2 downto 0);
    signal iy : unsigned(3 downto 0);

BEGIN

    iy <= ia + ib + ic;

	with A select iA <= 
		"000" when "000",
		"001" when "001",
		"010" when "010",
		"011" when "011",
		"100" when "100",
		"101" when "101",
		"110" when "110",
		"111" when "111";

    with B select iB <= 
		"000" when "000",
		"001" when "001",
		"010" when "010",
		"011" when "011",
		"100" when "100",
		"101" when "101",
		"110" when "110",
		"111" when "111";
    
    with C select iC <= 
		"000" when '0',
		"001" when '1';
    
    with iY select Y <= 
		"0000" when "0000",
		"0001" when "0001",
		"0010" when "0010",
		"0011" when "0011",
		"0100" when "0100",
		"0101" when "0101",
		"0110" when "0110",
		"0111" when "0111",
        "1000" when "1000",
		"1001" when "1001",
		"1010" when "1010",
		"1011" when "1011",
		"1100" when "1100",
		"1101" when "1101",
		"1110" when "1110",
		"1111" when "1111";

END ARCHITECTURE KC;

