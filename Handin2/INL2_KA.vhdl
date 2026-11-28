LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL2_KA IS

    port (
		D : in bit_vector(2 to 4);  
		S : in bit;
        C : in bit;
        Q : out bit_vector(2 to 4) 
	);

END ENTITY INL2_KA;

-- Behaviour should be a positive edge triggered 
-- register with async SET.

ARCHITECTURE KA OF INL2_KA IS
BEGIN

    -- D data, S set, C clk, Q out.

    process(s, c) -- sens list ignored at synth
    begin
        
        if s = '1' then
            Q <= "111";
        end if;

        if rising_edge(c) then -- never gate a clk
            if s = '0' then
                Q <= D;
            end if;
        end if;

    end process;

END ARCHITECTURE KA;

