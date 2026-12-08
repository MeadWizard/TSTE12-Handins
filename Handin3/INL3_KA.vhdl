LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_bit.all;

ENTITY INL3_KA IS

    port (
		C : in bit;  
		D : in bit_vector(4 downto 1);
        L : in bit;
        U : in bit;
        Q : out bit_vector(4 downto 1) 
	);

END ENTITY INL3_KA;

-- Behaviour should be counter with a load signal l 
-- from data signal d and also a count up/down signal u

ARCHITECTURE KA OF INL3_KA IS
BEGIN

    
    process(c) -- sens list ignored at synth
    begin
        
        if rising_edge(c) then -- never gate a clk
            if L = '1' then
                Q <= D;
            elsif L = '0' and U = '1' then 
                Q <= bit_vector(unsigned(Q) + 1);
            elsif L = '0' and U = '0' then 
                Q <= bit_vector(unsigned(Q) - 1);
            end if;
        end if;

    end process;

END ARCHITECTURE KA;

