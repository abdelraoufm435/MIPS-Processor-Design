
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY control IS
    PORT (
        opcode   : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct    : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);

        RegDst   : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        AluSrc   : OUT STD_LOGIC;
        MemtoReg : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        RegWrite : OUT STD_LOGIC;
        MemRead  : OUT STD_LOGIC;
        MemWrite : OUT STD_LOGIC;
        Branch   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
        AluOp    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        jump     : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        sign_ext : OUT STD_LOGIC
    );
END ENTITY control;

ARCHITECTURE arch OF control IS

BEGIN

        RegDst <= "01" WHEN (opcode = "000000") ELSE
                  "10" WHEN (opcode = "000011" OR opcode = "011011") ELSE
                  "00";

        AluSrc <= '1' WHEN (
                    opcode = "011011" OR
                    opcode = "011010" OR
                    opcode = "001000" OR
                    opcode = "001010" OR
                    opcode = "001100" OR
                    opcode = "001101" OR
                    opcode = "001110" OR
                    opcode = "100011" OR
                    opcode = "101011"
                  ) ELSE
                  '0';

        MemtoReg <= "01" WHEN (
                        (opcode = "000000" AND funct = "110000") OR
                        opcode = "100011"
                    ) ELSE
                    "10" WHEN (
                        (opcode = "000000" AND funct = "001001") OR
                        opcode = "000011" OR
                        opcode = "011011"
                    ) ELSE
                    "00";

        RegWrite <= '0' WHEN (
                        (opcode = "000000" AND funct = "001000") OR
                        opcode = "101011" OR
                        opcode = "000100" OR
                        opcode = "000101" OR
                        opcode = "000110" OR
                        opcode = "011000" OR
                        opcode = "011001" OR
                        opcode = "000111" OR
                        opcode = "000010" OR
                        opcode = "011010"
                    ) ELSE
                    '1';

        MemRead <= '1' WHEN (
                        opcode = "011011" OR
                        opcode = "011010" OR
                        opcode = "100011" OR
                        (opcode = "000000" AND funct = "110000")
                   ) ELSE
                   '0';

        MemWrite <= '1' WHEN (opcode = "101011") ELSE
                    '0';

        Branch <= "001" WHEN (opcode = "000100") ELSE
                  "010" WHEN (opcode = "000101") ELSE
                  "011" WHEN (opcode = "000110") ELSE
                  "100" WHEN (opcode = "011000") ELSE
                  "101" WHEN (opcode = "011001") ELSE
                  "110" WHEN (opcode = "000111") ELSE
                  "000";

        AluOp <= "10" WHEN (
                    opcode = "000000" AND
                    (funct = "100000" OR
                     funct = "100010" OR
                     funct = "100100" OR
                     funct = "100101" OR
                     funct = "100111" OR
                     funct = "100110" OR
                     funct = "101010")
                 ) ELSE
                 "01" WHEN (
                    opcode = "001010" OR
                    opcode = "000100" OR
                    opcode = "000101" OR
                    opcode = "000110" OR
                    opcode = "011000" OR
                    opcode = "011001" OR
                    opcode = "000111"
                 ) ELSE
                 "11" WHEN (
                    opcode = "001100" OR
                    opcode = "001101" OR
                    opcode = "001110"
                 ) ELSE
                 "00";

        jump <= "01" WHEN (
                    opcode = "000010" OR
                    opcode = "000011"
                ) ELSE
                "10" WHEN (
                    (opcode = "000000" AND
                     (funct = "001000" OR funct = "001001"))
                ) ELSE
                "11" WHEN (
                    opcode = "011010" OR
                    opcode = "011011"
                ) ELSE
                "00";

        sign_ext <= '1' WHEN (
                        opcode = "001000" OR
                        opcode = "001010" OR
                        opcode = "100011" OR
                        opcode = "101011" OR
                        opcode = "011010" OR
                        opcode = "011011" OR
                        opcode = "000100" OR
                        opcode = "000101" OR
                        opcode = "000110" OR
                        opcode = "011000" OR
                        opcode = "011001" OR
                        opcode = "000111"
                    ) ELSE
                    '0';


END ARCH;
