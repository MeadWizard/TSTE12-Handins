LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL3_KB IS

    port (
		C : in bit;
		R : in bit;
        A : in bit;
        B : in bit;
        Q : out bit 
	);

END ENTITY INL3_KB;

ARCHITECTURE KB OF INL3_KB IS

    signal A1 : bit := '0';
    signal A2 : bit := '0';
    signal A3 : bit := '0';

BEGIN

    Q <= A3;

	process(C, R) -- sens list ignored at synth
    begin
        
        if r = '1' then
            A1 <= '0';
            A2 <= '0';
            A3 <= '0';
        elsif rising_edge(c) then -- never gate a clk
            A1 <= A;
            A2 <= A1;
            A3 <= A and A1; -- jag avlider om 17 sekunder
        end if;

    end process;

END ARCHITECTURE KB;