--
-- VHDL Architecture handin1_lib.INL1_KA.KA
--
-- Created:
--          by - ivajo851.student-liu.se (muxen1-115.ad.liu.se)
--          at - 15:54:28 11/11/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY INL1_KA IS

    port (
		A : in bit_vector(4 downto 1);  
		Y : out bit 
	);

END ENTITY INL1_KA;

-- Behaviour should be a 4-input NOR-gate.

ARCHITECTURE KA OF INL1_KA IS
BEGIN

	Y <= not (A(4) or A(3) or A(2) or A(1));

END ARCHITECTURE KA;

