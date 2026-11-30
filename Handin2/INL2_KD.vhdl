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

-- Behaviour should be a NEGATIVE EDGE triggered 
-- shift register with SYNCHRONOUS SET.

ARCHITECTURE KD OF INL2_KD IS
BEGIN

    -- S set, D data, C clk, Q out.

	process(c) -- sens list ignored at synth
    begin

        if falling_edge(c) then -- never gate a clk

			if s = '1' then
            	Q <= "111";
        	end if;

			if s = '0' then
                -- Q <= Q(1 downto 0) & D; -- left shift
                Q <= D & Q(2 downto 1); -- right shift
            end if;
        end if;

    end process;

END ARCHITECTURE KD;

