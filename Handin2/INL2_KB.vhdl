LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL2_KB IS

    port (
		C : in bit;
		R : in bit;
        Q : out bit_vector(6 downto 3) 
	);

END ENTITY INL2_KB;

-- Behaviour should be a 4 bit positive edge triggered up counter
-- with async RESET.

ARCHITECTURE KB OF INL2_KB IS

    signal count : bit_vector (3 downto 0);

BEGIN

    -- C clk, R reset, Q out.

    Q <= count;

	process(c, r) -- sens list ignored at synth
    begin
        
        if r = '1' then
            count <= "0000";
        end if;

        if rising_edge(c) then -- never gate a clk
            if r = '0' then
                with count select
                    count <= 
                    "0000" when "1111",
                    "0001" when "0000",
                    "0010" when "0001",
                    "0011" when "0010",
                    "0100" when "0011",
                    "0101" when "0100",
                    "0110" when "0101",
                    "0111" when "0110",
                    "1000" when "0111",
                    "1001" when "1000",
                    "1010" when "1001",
                    "1011" when "1010",
                    "1100" when "1011",
                    "1101" when "1100",
                    "1110" when "1101",
                    "1111" when "1110",
                    "0000" when others;
            end if;
        end if;

    end process;

END ARCHITECTURE KB;