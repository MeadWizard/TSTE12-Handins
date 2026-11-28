LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL2_KD IS

    port (
		S : in bit;  
		D : in bit;
        C : in bit;
        Q : out bit_vector(2 downto 0) 
	);

END ENTITY INL2_KD;

-- Behaviour should be a 

ARCHITECTURE KD OF INL2_KD IS
BEGIN

	--Y <= not (A(4) or A(3) or A(2) or A(1));

END ARCHITECTURE KD;

