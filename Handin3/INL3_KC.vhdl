LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY INL3_KC IS

    port (
		A : in STD_LOGIC;  
		B : in STD_LOGIC;
        C : in STD_LOGIC;
        Y : out STD_LOGIC 
	);

END ENTITY INL3_KC;

-- Behaviour should be 

ARCHITECTURE KC OF INL3_KC IS

	signal internal : std_logic_vector(2 downto 0);
	signal is_H : std_logic;

BEGIN

	-- Y <= A or B or C;

	-- internal <= A & B & C;
	
	--Y_bit <= A or B or C;
	
	process(A,B,C)
	begin
		if (A = 'U' or B = 'U' or C = 'U' or A = 'X' or B = 'X' or C = 'X') then
			Y <= 'X';
		elsif (A = 'H' or B = 'H' or C = 'H') then
			Y <= 'H';
		elsif (A = '1' or B = '1' or C = '1') then
			Y <= '1';
		elsif (A = 'L' or B = 'L' or C = 'L') then
			Y <= 'L';
		else
			Y <= '0';
		end if;
	end process;

	/*
	process(A,R,C) -- sens list ignored at synth
    begin
        
        if r = '1' then
            A1 <= '0';
            A2 <= '0';
            A3 <= '0';
        elsif rising_edge(c) then -- never gate a clk
            A1 <= A;
            A2 <= A1;
            A3 <= A1 and A2;
        end if;

    end process;
	*/
	
	/*
	with internal select y <=
		'H' when (internal(0) = 'H' or internal(1) = 'H' or internal(2) = 'H'),
		'L' when (A = 'L' or B = 'L' or C = 'L'),
		'1' when "001" | "010" | "011" | "100" | "101" | "110" | "111",
		'0' when "000";
	*/

	/*
	case internal is
    	when "000" =>
        	null;
    	when "001" =>
        	null;
	end case;
	*/

END ARCHITECTURE KC;

