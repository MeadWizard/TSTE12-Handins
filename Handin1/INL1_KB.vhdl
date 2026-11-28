--
-- VHDL Architecture handin1_lib.INL1_KB.KB
--
-- Created:
--          by - ivajo851.student-liu.se (muxen1-115.ad.liu.se)
--          at - 15:55:30 11/11/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY INL1_KB IS

    port (
		A : in bit;  
		Y : out bit 
	);

END ENTITY INL1_KB;

-- Behaviour should be an inverter with a 4 ns output delay.
-- Any output pulse shorter than 4 ns should be filtered out.

ARCHITECTURE KB OF INL1_KB IS
BEGIN

    -- En process uppdateras ur simulerings-synpunkt varje gång dess argument genomgår ett event (ändrar värde)
    
    process(A)
    begin
        -- "after delay"-syntaxen schemalägger en ändring 
        -- Detta är inte syntetiserbart eftersom syntes-verktyg ignorerar "after delay" och en process "sensitivity list"
        -- Varför? För det säger referensguiden: https://www.vhdl-online.de/courses/system_design/synthesis/rtl-style

        Y <= not A after 4 ns;
    
    end process;

    -- Denna process kommer alltså ignorera pulser 
    -- kortare än 4 ns under simulering

END ARCHITECTURE KB;