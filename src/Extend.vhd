
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Extend IS
    PORT (
        input16  : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
        sign_ext : IN  STD_LOGIC;
        output32 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Extend;

ARCHITECTURE arch OF Extend IS
BEGIN
    PROCESS(input16, sign_ext)
    BEGIN
        IF sign_ext = '1' THEN
            -- Sign extension
            output32 <= (31 DOWNTO 16 => input16(15)) & input16;
        ELSE
            -- Zero extension
            output32 <= x"0000" & input16;
        END IF;
    END PROCESS;
END arch;
