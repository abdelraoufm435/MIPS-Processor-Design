
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY PC IS
    PORT (
        clk       : IN  STD_LOGIC;
        rst       : IN  STD_LOGIC;
        PC_input  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        PC_output : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END PC;

ARCHITECTURE arch OF PC IS

    SIGNAL currentPC : STD_LOGIC_VECTOR(31 DOWNTO 0)
        := (OTHERS => '0');

BEGIN

    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN

            IF rst = '1' THEN
                currentPC <= (OTHERS => '0');

            ELSE
                currentPC <= PC_input;
            END IF;

        END IF;
    END PROCESS;

    PC_output <= currentPC;

END arch;
