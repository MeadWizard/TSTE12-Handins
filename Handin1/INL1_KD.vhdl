--
-- VHDL Architecture handin1_lib.INL1_KD.KD
--
-- Created:
--          by - ivajo851.student-liu.se (muxen1-115.ad.liu.se)
--          at - 15:59:45 11/11/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY INL1_KD IS

    port (
		A : in bit_vector(0 to 3);
		B : in bit_vector(1 downto 0);  
		Y : out bit 
	);

END ENTITY INL1_KD;

-- Behaviour should be equal to that of a mux
-- where B is the SELECTor of what bit in A 
-- to output to Y

ARCHITECTURE KD OF INL1_KD IS
BEGIN

    with B select Y <= 

		A(0) when "00",
		A(1) when "01",
		A(2) when "10",
		A(3) when "11";
		
		-- 'X' when others; -- endast för std_logic

END ARCHITECTURE KD;

