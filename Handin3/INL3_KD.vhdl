LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL3_KD IS

    generic (
        del : time := 3 ns
    );

    port (
		A : in bit;
        Y : out bit 
	);

END ENTITY INL3_KD;

-- Behaviour should be 

ARCHITECTURE KD OF INL3_KD IS
BEGIN
	
    Y <= not A after del;

END ARCHITECTURE KD;

