
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY BranchControl IS
    PORT (
        zflag, nflag, vflag : IN STD_LOGIC;
        Branch              : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
        PC_src              : OUT STD_LOGIC
    );
END BranchControl;

ARCHITECTURE Behavioral OF BranchControl IS

    SIGNAL beq, bne, blt, bge, ble, bgt : STD_LOGIC;

BEGIN

    -- Signed branch conditions
    beq <= zflag;
    bne <= NOT zflag;
    blt <= nflag XOR vflag;
    bge <= NOT (nflag XOR vflag);
    ble <= (nflag XOR vflag) OR zflag;
    bgt <= NOT ((nflag XOR vflag) OR zflag);

    -- Branch selection
    WITH Branch SELECT
        PC_src <= '0' WHEN "000",
                  beq  WHEN "001",
                  bne  WHEN "010",
                  blt  WHEN "011",
                  ble  WHEN "100",
                  bgt  WHEN "101",
                  bge  WHEN "110",
                  '0'  WHEN OTHERS;

END Behavioral;
