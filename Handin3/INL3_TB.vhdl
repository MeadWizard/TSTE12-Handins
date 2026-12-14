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
    --signal tb_B2 : bit;
    signal tb_Q2 : bit;

    constant testdata_len : integer := 49-1;
    signal tb_C2_testdata : bit_vector(0 to testdata_len);
    signal tb_R2_testdata : bit_vector(0 to testdata_len);
    signal tb_A2_testdata : bit_vector(0 to testdata_len);
    signal tb_Q2_testdata : bit_vector(0 to testdata_len);

    signal tb_A3 : STD_LOGIC;
    signal tb_B3 : STD_LOGIC;
    signal tb_C3 : STD_LOGIC;
    signal tb_Y3 : STD_LOGIC;

    signal tb_A4_4ns : bit;
    signal tb_Y4_4ns : bit;
    signal tb_A4_5ns : bit;
    signal tb_Y4_5ns : bit;
    constant tb_Del4_4ns : time := 4 ns;
    constant tb_Del4_5ns : time := 5 ns;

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
            --B : in bit;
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
        generic (
        del : time := 3 ns
        );
        port (
		A : in bit;
        Y : out bit 
	    );
	end component;

begin

    process 

        variable passed : BOOLEAN;

    begin
        
        report " " & HT & HT & "Starting simulation...";
        passed := TRUE;



        --- INL3_KA ---
        report "";
        report "  " & HT & "KA:";

        tb_U1 <= '1';
        tb_L1 <= '1';
        tb_D1 <= "0110";
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "0110" then
            report HT & "KA 1" & HT & "pass";
        else
            report HT & "KA 1" & HT & "FAIL...!!!";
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
            report HT & "KA 1+" & HT & "pass";
        else
            report HT & "KA 1+" & HT & "FAIL...!!!";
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
            report HT & "KA 2" & HT & "pass";
        else
            report HT & "KA 2" & HT & "FAIL...!!!";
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
            report HT & "KA 1++" & HT & "pass";
        else
            report HT & "KA 1++" & HT & "FAIL...!!!";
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
            report HT & "KA 3" & HT & "pass";
        else
            report HT & "KA 3" & HT & "FAIL...!!!";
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
            report HT & "KA 1+++" & HT & "pass";
        else
            report HT & "KA 1+++" & HT & "FAIL...!!!";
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
            report HT & "KA 3" & HT & "pass";
        else
            report HT & "KA 3" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;



        --- INL3_KB ---
        report "";
        report HT & "KB:";

        tb_C2_testdata <= "0110011001100110011001100110011001100110011001100";
        tb_R2_testdata <= "1111110000000000000000000000000000001100000000000";
        tb_A2_testdata <= "1111110000101101110111110001000111001101111111001";
        --tb_B2 <= '0';
        tb_Q2_testdata <= "0000000000000000001000001000000000000000000000110";

        for i in 0 to testdata_len loop
                tb_C2 <= tb_C2_testdata(i);
                tb_R2 <= tb_R2_testdata(i);
                tb_A2 <= tb_A2_testdata(i);
                wait for 1 ns;
                if tb_Q2 = tb_Q2_testdata(i) then
                    NULL;
                    report HT & "KB " & integer'image(i) & HT & "pass"; 
                    -- i är en integer och datatype'image(signal) ger utskrift.
                    -- https://electronics.stackexchange.com/questions/516296/printing-the-value-of-a-signal
                else
                    report HT & "KB " & integer'image(i) & HT & "FAIL...!!!";
                    passed := FALSE;
                end if;    
                wait for 1 ns;
        end loop;

        /*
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
            report HT & "KB " & integer'image(testdata_len+1) & HT & "pass";
        else
            report HT & "KB " & integer'image(testdata_len+1) & HT & "FAIL...!!!";
            passed := FALSE;
        end if;
        */


        --- INL3_KC ---
        report "";
        report HT & "KC:";

        tb_A3 <= '1';
        tb_B3 <= '0';
        tb_C3 <= '1';
        wait for 2 ns;
        if tb_Y3 = '1' then
            report HT & "KC 1" & HT & "pass";
        else
            report HT & "KC 1" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;
        


        tb_A3 <= 'U';
        tb_B3 <= '1';
        tb_C3 <= '0';
        wait for 2 ns;
        if tb_Y3 = 'X' then -- Detta kan omöjligt vara rätt
            report HT & "KC 2" & HT & "pass";
        else
            report HT & "KC 2" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;



        tb_A3 <= '0';
        tb_B3 <= '0';
        tb_C3 <= 'L';
        wait for 2 ns;
        if tb_Y3 = 'L' then
            report HT & "KC 3" & HT & "pass";
        else
            report HT & "KC 3" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;



        --- INL3_KD ---
        report "";
        report HT & "KD:";

        tb_A4_4ns <= '1'; -- EJ KLAR
        wait for 15 ns;
        tb_A4_4ns <= '0';
        wait for 4 ns;
        if tb_Y4_4ns = '1' then
            report HT & "KD 1" & HT & "pass";
        else
            report HT & "KD 1" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;



        tb_A4_5ns <= '0'; 
        wait for 6 ns;
        tb_A4_5ns <= '1';
        wait for 2 ns;
        tb_A4_5ns <= '0';
        if tb_Y4_5ns = '1' then
            report HT & "KD 2" & HT & "pass";
        else
            report HT & "KD 2" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;
        wait for 3 ns;
        if tb_Y4_5ns = '1' then
            report HT & "KD 2+" & HT & "pass";
        else
            report HT & "KD 2+" & HT & "FAIL...!!!";
            passed := FALSE;
        end if;

        

        -----------------------------------

        if passed then
            report "";
            report HT & "Handin3 PASSED all tests.";
            report "";
        else
            report "";
            report HT & "Handin3 FAILED!!!";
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
        --B => tb_B2,
        Q => tb_Q2
    );

    UUT3 : INL3_KC
    port map(
        A => tb_A3,
        B => tb_B3,
        C => tb_C3,
        Y => tb_Y3
    );

    UUT4_4NS : INL3_KD
    generic map(
        del => tb_del4_4ns
    )
    port map(
        A => tb_A4_4ns,
        Y => tb_Y4_4ns
    );
    
    UUT4_5NS : INL3_KD
    generic map(
        del => tb_del4_5ns 
    )
    port map(
        A => tb_A4_5ns,
        Y => tb_Y4_5ns
    );

end architecture;