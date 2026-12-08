LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL3_KC IS

    port (
		A : in STD_LOGIC;  
		B : in STD_LOGIC;
        C : in STD_LOGIC;
        Y : out STD_LOGIC 
	);

END ENTITY INL3_KC;

-- Behaviour should be 

ARCHITECTURE KC OF INL3_KC IS

	signal internal : std_logic_vector(2 downto 0);

BEGIN

	-- Y <= A or B or C;

	/*
	internal <= A & B & C;
	Y_bit <= A or B or C;
	
	case internal select Y_std <=
		'1' when (internal(0) = 'H' or B = 'H' or C = 'H'),
		'H' when (A = 'H' or B = 'H' or C = 'H'),
		'U' when others;
	*/

END ARCHITECTURE KC;

