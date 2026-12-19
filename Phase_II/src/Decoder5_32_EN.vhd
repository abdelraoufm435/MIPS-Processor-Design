
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Decoder5_32_EN IS
     PORT (
        I : in STD_LOGIC_VECTOR(4 DOWNTO 0); 
        EN : in STD_LOGIC; 
        O : out STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Decoder5_32_EN;

ARCHITECTURE Behavioral OF Decoder5_32_EN IS
BEGIN
    PROCESS(I,EN)
    BEGIN
    O <= (others => '0');
        IF (EN = '1') THEN
            O(to_integer(unsigned(I))) <= '1';
        END IF;
        END PROCESS;

END Behavioral;
