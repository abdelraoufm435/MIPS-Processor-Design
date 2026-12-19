
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU IS
    PORT (
        data1  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        data2  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        aluop  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        dataout: OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        zflag  : OUT STD_LOGIC
    );
END ENTITY ALU;

ARCHITECTURE arch OF ALU IS
    SIGNAL RESULT : STD_LOGIC_VECTOR(31 DOWNTO 0);
BEGIN

    PROCESS(data1, data2, aluop)
    BEGIN
        CASE aluop IS
            WHEN "0000" =>
                RESULT <= data1 AND data2;

            WHEN "0001" =>
                RESULT <= data1 OR data2;

            WHEN "0010" =>
                RESULT <= STD_LOGIC_VECTOR(
                    SIGNED(data1) + SIGNED(data2)
                );

            WHEN "0110" =>
                RESULT <= STD_LOGIC_VECTOR(
                    SIGNED(data1) - SIGNED(data2)
                );

            WHEN "1100" =>
                RESULT <= data1 NOR data2;

            WHEN "0111" =>
                IF SIGNED(data1) < SIGNED(data2) THEN
                    RESULT <= x"00000001";
                ELSE
                    RESULT <= x"00000000";
                END IF;

            WHEN OTHERS =>
                RESULT <= (OTHERS => '0');
        END CASE;
    END PROCESS;

    dataout <= RESULT;
    zflag <= '1' WHEN RESULT = x"00000000" ELSE '0';

END ARCH;
