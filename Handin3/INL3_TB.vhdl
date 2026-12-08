LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

entity tb3 is 
end;

architecture a of tb3 is

    signal tb_C1 : bit;  
    signal tb_D1 : bit_vector(4 downto 1);
    signal tb_L1 : bit;
    signal tb_U1 : bit;
    signal tb_Q1 : bit_vector(4 downto 1);

    signal tb_C2 : bit;
    signal tb_R2 : bit;
    signal tb_A2 : bit;
    signal tb_B2 : bit;
    signal tb_Q2 : bit;

    signal tb_A3 : STD_LOGIC;
    signal tb_B3 : STD_LOGIC;
    signal tb_C3 : STD_LOGIC;
    signal tb_Y3 : STD_LOGIC;

    signal tb_A4 : bit;
    signal tb_Y4 : bit;

    component INL3_KA is
		port(		
			C : in bit;  
		    D : in BIT_VECTOR(4 downto 1);
            L : in bit;
            U : in bit;
            Q : out bit_vector(4 downto 1) 
            );
	end component;

     component INL3_KB is
		port(		
			C : in bit;
            R : in bit;
            A : in bit;
            B : in bit;
            Q : out bit  
			);
	end component;

     component INL3_KC is
		port(		
			A : in STD_LOGIC;  
            B : in STD_LOGIC;
            C : in STD_LOGIC;
            Y : out STD_LOGIC 
			);
	end component;

    component INL3_KD is
		port(		
			A : in bit;
            Y : out bit 
			);
	end component;

begin

    process 

        variable passed : BOOLEAN;
        -- variable generic Del : in time;
        -- variable generic Del : in time;

    begin
        
        report " " & HT & "Starting simulation...";
        passed := TRUE;



        --- INL3_KA ---
        report "";
        report " " & HT & "KA:";

        tb_U1 <= '1';
        tb_L1 <= '1';
        tb_D1 <= "0110";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "0110" then
            report HT & "KA 1 passed";
        else
            report HT & "KA 1 FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '0';
        tb_L1 <= '1';
        tb_D1 <= "1010";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "1010" then
            report HT & "KA 1+ passed";
        else
            report HT & "KA 1+ FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '0';
        tb_L1 <= '0';
        tb_D1 <= "1111";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "1001" then
            report HT & "KA 2 passed";
        else
            report HT & "KA 2 FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '0';
        tb_L1 <= '1';
        tb_D1 <= "1100";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "1100" then
            report HT & "KA 1++ passed";
        else
            report HT & "KA 1++ FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '1';
        tb_L1 <= '0';
        tb_D1 <= "1111";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "1101" then
            report HT & "KA 3 passed";
        else
            report HT & "KA 3 FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '0';
        tb_L1 <= '1';
        tb_D1 <= "1111";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "1111" then
            report HT & "KA 1+++ passed";
        else
            report HT & "KA 1+++ FAILED...!!!";
            passed := FALSE;
        end if;



        tb_U1 <= '1';
        tb_L1 <= '0';
        tb_D1 <= "1001";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "0000" then
            report HT & "KA 3 passed";
        else
            report HT & "KA 3 FAILED...!!!";
            passed := FALSE;
        end if;



        --- INL3_KB ---
        report "";
        report HT & "KB:";
        report HT & "[OBS: EJ KLAR]";

        tb_C2 <= '0';
        tb_R2 <= '0';
        tb_A2 <= '1';
        tb_B2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';
        wait for 2 ns;

        tb_C2 <= '0';
        tb_R2 <= '0';
        tb_A2 <= '1';
        tb_B2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';
        wait for 2 ns;

        tb_C2 <= '0';
        tb_R2 <= '0';
        tb_A2 <= '0';
        tb_B2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';
        wait for 2 ns;

        if tb_Q2 = '1' then
            report HT & "KB 1 passed";
        else
            report HT & "KB 1 FAILED...!!!";
            passed := FALSE;
        end if;



        --- INL3_KC ---
        report "";
        report HT & "KC:";

        tb_A3 <= '1';
        tb_B3 <= '0';
        tb_C3 <= '1';
        wait for 2 ns;
        if tb_Y3 = '1' then
            report HT & "KC 1 passed";
        else
            report HT & "KC 1 FAILED...!!!";
            passed := FALSE;
        end if;
        


        tb_A3 <= 'U';
        tb_B3 <= '1';
        tb_C3 <= '0';
        wait for 2 ns;
        if tb_Y3 = 'X' then -- Detta kan omöjligt vara rätt
            report HT & "KC 2 passed";
        else
            report HT & "KC 2 FAILED...!!!";
            passed := FALSE;
        end if;



        tb_A3 <= '0';
        tb_B3 <= '0';
        tb_C3 <= 'L';
        wait for 2 ns;
        if tb_Y3 = 'L' then
            report HT & "KC 3 passed";
        else
            report HT & "KC 3 FAILED...!!!";
            passed := FALSE;
        end if;



        --- INL3_KD ---
        report "";
        report HT & "KD:";
        report HT & "[OBS: EJ KLAR]";

        -- LÄGG TILL GENEREIC: DEL ???
        tb_A4 <= '1'; -- EJ KLAR
        wait for 15 ns;
        tb_A4 <= '0';
        wait for 4 ns;
        if tb_Y4 = '1' then
            report HT & "KD 1 passed";
        else
            report HT & "KD 1 FAILED...!!!";
            passed := FALSE;
        end if;



        -- LÄGG TILL GENEREIC: DEL ???
        tb_A4 <= '0'; 
        wait for 6 ns;
        tb_A4 <= '1';
        wait for 2 ns;
        tb_A4 <= '0';
        if tb_Y4 = '1' then
            report HT & "KD 2 passed";
        else
            report HT & "KD 2 FAILED...!!!";
            passed := FALSE;
        end if;
        wait for 3 ns;
        if tb_Y4 = '1' then
            report HT & "KD 2+ passed";
        else
            report HT & "KD 2+ FAILED...!!!";
            passed := FALSE;
        end if;



        if passed then
            report "";
            report HT & "!!! Handin 1 PASSED all tests !!!";
            report "";
        else
            report "";
            report HT & "!!! Handin 1 FAILED atleast once !!!";
            report "";
        end if;

        report HT & "Stopping simulation...";
        wait;

    end process;

    UUT1 : INL3_KA
    port map(
        C => tb_C1,
        D => tb_D1,
        L => tb_L1,
        U => tb_U1,
        Q => tb_Q1
    );

    UUT2 : INL3_KB
    port map(
        C => tb_C2,
        R => tb_R2,
        A => tb_A2,
        B => tb_B2,
        Q => tb_Q2
    );

    UUT3 : INL3_KC
    port map(
        A => tb_A3,
        B => tb_B3,
        C => tb_C3,
        Y => tb_Y3
    );

    UUT4 : INL3_KD
    port map(
        A => tb_A4,
        Y => tb_Y4
    );

end architecture;