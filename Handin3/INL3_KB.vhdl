LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL3_KB IS

    port (
		C : in bit;
		R : in bit;
        A : in bit;
        --B : in bit;
        Q : out bit 
	);

END ENTITY INL3_KB;

ARCHITECTURE KB OF INL3_KB IS

    signal A_curr : bit := '0';
    signal A_prev : bit := '0';

BEGIN

    Q <= A_curr and A_prev and (not A);

	process(C, R, A) -- sens list ignored at synth
    begin
        
        if r = '1' then
            A_curr <= '0';
            A_prev <= '0';
        elsif rising_edge(c) then -- never gate a clk
            A_curr <= A;
            A_prev <= A_curr;
        end if;

    end process;

END ARCHITECTURE KB;