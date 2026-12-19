
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY mux8to1 IS
    PORT (
        I0, I1, I2, I3 : IN STD_LOGIC;
        I4, I5, I6, I7 : IN STD_LOGIC;
        S              : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
        Y              : OUT STD_LOGIC
    );
END ENTITY mux8to1;

ARCHITECTURE arch OF mux8to1 IS
BEGIN

    WITH S SELECT
        Y <= I0 WHEN "000",
             I1 WHEN "001",
             I2 WHEN "010",
             I3 WHEN "011",
             I4 WHEN "100",
             I5 WHEN "101",
             I6 WHEN "110",
             I7 WHEN "111",
                '0' WHEN OTHERS;    
END ARCH;
