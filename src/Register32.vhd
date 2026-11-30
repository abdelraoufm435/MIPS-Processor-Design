
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY register32 IS
generic(n: Natural := 32);  
    PORT (
        clk : IN  STD_LOGIC;     
        EN : IN  STD_LOGIC;     
        d   : IN  STD_LOGIC_VECTOR (n-1 DOWNTO 0);  
        q   : OUT STD_LOGIC_VECTOR (n-1 DOWNTO 0) 
    );
END register32;


ARCHITECTURE Behavioral OF register32 IS

BEGIN   

    PROCESS (clk)
   BEGIN
    IF rising_edge(clk) THEN
        IF EN = '1' THEN
            q <= d;
        END IF;
    END IF;
    END PROCESS;
END Behavioral;
