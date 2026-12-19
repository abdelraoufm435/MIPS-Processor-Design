
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Shift_Left_2 IS
    PORT (
        input32  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        output32 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Shift_Left_2;

ARCHITECTURE arch OF Shift_Left_2 IS
BEGIN

    output32 <= input32(29 DOWNTO 0) & "00";

END arch;
