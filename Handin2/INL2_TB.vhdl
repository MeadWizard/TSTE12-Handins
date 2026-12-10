entity tb2 is 
end;

architecture a of tb2 is

    signal tb_D1 : bit_vector(2 to 4);  
    signal tb_S1 : bit;
    signal tb_C1 : bit;
    signal tb_Q1 : bit_vector(2 to 4);

    signal tb_C2 : bit;
    signal tb_R2 : bit;
    signal tb_Q2 : bit_vector(6 downto 3);

    signal tb_A3 : bit_vector(5 downto 3);
    signal tb_B3 : bit_vector(3 downto 1);
    signal tb_C3 : bit;
    signal tb_Y3 : bit_vector(1 to 4);

    signal tb_S4 : bit;
    signal tb_D4 : bit;
    signal tb_C4 : bit;
    signal tb_Q4 : bit_vector(2 downto 0);

    component INL2_KA is
		port(		
			D : in bit_vector(2 to 4);  
		    S : in bit;
            C : in bit;
            Q : out bit_vector(2 to 4) 
            );
	end component;

     component INL2_KB is
		port(		
			C : in bit;
		    R : in bit;
            Q : out bit_vector(6 downto 3)  
			);
	end component;

     component INL2_KC is
		port(		
			A : in bit_vector(5 downto 3);  
            B : in bit_vector(3 downto 1);
            C : in bit;
            Y : out bit_vector(1 to 4)  
			);
	end component;

    component INL2_KD is
		port(		
			S : in bit;  
            D : in bit;
            C : in bit;
            Q : out bit_vector(2 downto 0) 
			);
	end component;

begin

    process 

        variable passed : BOOLEAN;

    begin
        
        report " " & HT & "Starting simulation...";
        report "";

        passed := TRUE;

        --- INL2_KA ---
        report " " & HT & "KA:";

        tb_D1 <= "010";
        tb_S1 <= '1';
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "111" then
            report HT & "KA 1 passed";
        else
            report HT & "KA 1 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_D1 <= "011";
        tb_S1 <= '0';
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "011" then
            report HT & "KA 2 passed";
        else
            report HT & "KA 2 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_S1 <= '1';
        tb_C1 <= '0';
        wait for 2 ns;
        tb_C1 <= '1';
        wait for 2 ns;
        if tb_Q1 = "111" then
            report HT & "KA 3 passed";
        else
            report HT & "KA 3 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL2_KB ---
        report HT & "KB:";

        tb_C2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';
        tb_R2 <= '1';
        wait for 2 ns;
        if tb_Q2 = "0000" then
            report HT & "KB 1 passed";
        else
            report HT & "KB 1 FAILED...!!!";
            passed := FALSE;
        end if;
        
        tb_C2 <= '0';
        tb_R2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';    
        wait for 2 ns;
        if tb_Q2 = "0001" then
            report HT & "KB 2 passed";
        else
            report HT & "KB 2 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_C2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';
        wait for 2 ns;    
        if tb_Q2 = "0010" then
            report HT & "KB 3 passed";
        else
            report HT & "KB 3 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_C2 <= '0';
        wait for 2 ns;
        tb_C2 <= '1';  
        wait for 2 ns;  
        if tb_Q2 = "0011" then
            report HT & "KB 4 passed";
        else
            report HT & "KB 4 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_R2 <= '1';
        wait for 2 ns;
        if tb_Q2 = "0000" then
            report HT & "KB 5 passed";
        else
            report HT & "KB 5 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL2_KC ---
        report HT & "KC:";

        wait for 2 ns;
        tb_A3 <= "010";
        tb_B3 <= "011";
        tb_C3 <= '1';
        wait for 2 ns;
        if tb_Y3 = "0110" then
            report HT & "KC 1 passed";
        else
            report HT & "KC 1 FAILED...!!!";
            passed := FALSE;
        end if;
        
        wait for 2 ns;
        tb_A3 <= "110";
        tb_B3 <= "010";
        tb_C3 <= '0';
        wait for 2 ns;
        if tb_Y3 = "1000" then
            report HT & "KC 2 passed";
        else
            report HT & "KC 2 FAILED...!!!";
            passed := FALSE;
        end if;

        wait for 2 ns;
        tb_A3 <= "111";
        tb_B3 <= "111";
        tb_C3 <= '1';
        wait for 2 ns;
        if tb_Y3 = "1111" then
            report HT & "KC 3 passed";
        else
            report HT & "KC 3 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL2_KD ---
        report HT & "KD:";
        /*
        if tb_Q4 = "000" then
            report HT & "Signal Q is 000";
        else
            report HT & "Bad bad not good";
            passed := FALSE;
        end if;
        */
        wait for 2 ns;
        tb_S4 <= '0';
        tb_D4 <= '1';
        tb_C4 <= '1';
        wait for 2 ns;
        tb_C4 <= '0';
        wait for 2 ns;
        if tb_Q4 = "100" then
            report HT & "KD 1 passed";
        else
            report HT & "KD 1 FAILED...!!!";
            passed := FALSE;
        end if;

        wait for 2 ns;
        tb_S4 <= '0';
        tb_D4 <= '0';
        tb_C4 <= '1';
        wait for 2 ns;
        tb_C4 <= '0';
        wait for 2 ns;
        if tb_Q4 = "010" then
            report HT & "KD 2 passed";
        else
            report HT & "KD 2 FAILED...!!!";
            passed := FALSE;
        end if;

        wait for 2 ns;
        tb_S4 <= '1';
        tb_D4 <= '0';
        tb_C4 <= '1';
        wait for 2 ns;
        tb_C4 <= '0';
        wait for 2 ns;
        if tb_Q4 = "111" then
            report HT & "KD 3 passed";
        else
            report HT & "KD 3 FAILED...!!!";
            passed := FALSE;
        end if;

        if passed then
            report "";
            report HT & "!!! Handin 2 PASSED all tests !!!";
            report "";
        else
            report "";
            report HT & "!!! Handin 2 FAILED atleast once !!!";
            report "";
        end if;

        report HT & "Stopping simulation...";
        wait for 50 ns;

    end process;

    UUT1 : INL2_KA
    port map(
        D => tb_D1,
        S => tb_S1,
        C => tb_C1,
        Q => tb_Q1
    );

    UUT2 : INL2_KB
    port map(
        C => tb_C2,
        R => tb_R2,
        Q => tb_Q2
    );

    UUT3 : INL2_KC
    port map(
        A => tb_A3,
        B => tb_B3,
        C => tb_C3,
        Y => tb_Y3
    );

    UUT4 : INL2_KD
    port map(
        S => tb_S4,
        D => tb_D4,
        C => tb_C4,
        Q => tb_Q4
    );

end architecture;