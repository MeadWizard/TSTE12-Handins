-- Lägg in detta i din testbänk framtida Ivar

entity tb1 is 
end;

architecture a of tb1 is

    signal tb_A1 : bit_vector(4 downto 1);  
    signal tb_Y1 : bit;

    signal tb_A2 : bit;
    signal tb_Y2 : bit;
    
    signal tb_A3 : bit_vector(1 to 3);
    signal tb_Y3 : bit;

    signal tb_A4 : bit_vector(0 to 3);
    signal tb_B4 : bit_vector(1 downto 0);
    signal tb_Y4 : bit;

    component INL1_KA is
		port(		
			A : in bit_vector(4 downto 1);  
		    Y : out bit 
			);
	end component;

     component INL1_KB is
		port(		
			A : in bit;  
		    Y : out bit 
			);
	end component;

     component INL1_KC is
		port(		
			A : in bit_vector(1 to 3);  
		    Y : out bit 
			);
	end component;

     component INL1_KD is
		port(		
			A : in bit_vector(0 to 3);
            B : in bit_vector(1 downto 0);  
		    Y : out bit 
			);
	end component;

begin

    UUT1 : INL1_KA
    port map(
        A => tb_A1,
        Y => tb_Y1
    );

    UUT2 : INL1_KB
    port map(
        A => tb_A2,
        Y => tb_Y2
    );

    UUT3 : INL1_KC
    port map(
        A => tb_A3,
        Y => tb_Y3
    );

    UUT4 : INL1_KD
    port map(
        A => tb_A4,
        B => tb_B4,
        Y => tb_Y4
    );

    process 

        variable passed : BOOLEAN;

    begin

        report " " & HT & "Starting simulation...";
        report "";

        passed := TRUE;

        --- INL1_KA ---
        report " " & HT & "KA:";

        tb_A1 <= "0000";
        wait for 2 ns;
        if tb_Y1 = '1' then
            report HT & "KA 1 passed";
        else
            report HT & "KA 1 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_A1 <= "1010";
        wait for 2 ns;
        if tb_Y1 = '0' then
            report HT & "KA 2 passed";
        else
            report HT & "KA 2 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_A1 <= "0111";
        wait for 2 ns;
        if tb_Y1 = '0' then
            report HT & "KA 3 passed";
        else
            report HT & "KA 3 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL1_KB ---
        report HT & "KB:";

        tb_A2 <= '1';
        wait for 10 ns;
        if tb_Y2 = '0' then
            report HT & "KB 1 passed";
        else
            report HT & "KB 1 FAILED...!!!";
            passed := FALSE;
        end if;
        
        tb_A2 <= '0';
        wait for 10 ns;
        -- "long time"
        wait for 2 ns;
        tb_A2 <= '1';
        wait for 2 ns;
        tb_A2 <= '0';
        if tb_Y2 = '1' then
            report HT & "KB 2 passed";
        else
            report HT & "KB 2 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_A2 <= '1';
        wait for 6 ns;
        tb_A2 <= '0';
        wait for 4 ns;
        if tb_Y2 = '1' then
            report HT & "KB 3 passed";
        else
            report HT & "KB 3 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL1_KC ---
        report HT & "KC:";

        tb_A3 <= "010";
        wait for 2 ns;
        if tb_Y3 = '0' then
            report HT & "KC 1 passed";
        else
            report HT & "KC 1 FAILED...!!!";
            passed := FALSE;
        end if;
        
        tb_A3 <= "110";
        wait for 2 ns;
        if tb_Y3 = '1' then
            report HT & "KC 2 passed";
        else
            report HT & "KC 2 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_A3 <= "101";
        wait for 2 ns;
        if tb_Y3 = '1' then
            report HT & "KC 3 passed";
        else
            report HT & "KC 3 FAILED...!!!";
            passed := FALSE;
        end if;

        --- INL1_KD ---
        report HT & "KD:";
            
        tb_A4 <= "0100";
        tb_B4 <= "01";
        wait for 2 ns;
        if tb_Y4 = '1' then
            report HT & "KD 1 passed";
        else
            report HT & "KD 1 FAILED...!!!";
            passed := FALSE;
        end if;

        tb_A4 <= "1101";
        tb_B4 <= "10";
        wait for 2 ns;
        if tb_Y4 = '0' then
            report HT & "KD 2 passed";
        else
            report HT & "KD 2 FAILED...!!!";
            passed := FALSE;
        end if;

        if passed then
            report "";
            report HT & "!!! Handin 1 PASSED all tests !!!";
            report "";
        else
            report "";
            report HT & "!!! Handin 1 FAILED atleast tests !!!";
            report "";
        end if;

        report HT & "Stopping simulation...";
        wait for 50 ns;

    end process;

end architecture;