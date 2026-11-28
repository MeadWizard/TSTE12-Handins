--
-- VHDL Architecture handin1_lib.INL1_KC.KC
--
-- Created:
--          by - ivajo851.student-liu.se (muxen1-115.ad.liu.se)
--          at - 15:58:32 11/11/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY INL1_KC IS

    port (
		A : in bit_vector(1 to 3);  
		Y : out bit 
	);

END ENTITY INL1_KC;

-- Behaviour should give output 1
-- only if two of the inputs are '1'

ARCHITECTURE KC OF INL1_KC IS
BEGIN

	-- Testar med lite "ful" kod 
	-- bara för att se om det går
	
	with A select
		Y <= 
		'1' when "011" | "101",
		'1' when "110",
		'0' when "010",
		'0' when others;

END ARCHITECTURE KC;

