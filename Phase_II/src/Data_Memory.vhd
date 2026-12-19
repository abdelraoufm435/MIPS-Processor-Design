
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Data_Memory IS
    PORT (
        clk       : IN STD_LOGIC;
        rst       : IN STD_LOGIC;
        memread   : IN STD_LOGIC;
        memwrite  : IN STD_LOGIC;
        address   : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        writedata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        readdata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Data_Memory;

ARCHITECTURE arch OF Data_Memory IS

    TYPE memory_array IS ARRAY (0 TO 255)
        OF STD_LOGIC_VECTOR(31 DOWNTO 0);

    SIGNAL memory : memory_array :=
        (OTHERS => (OTHERS => '0'));

BEGIN

    -- Asynchronous read operation
    PROCESS(address, memread, memory)
    BEGIN
        IF memread = '1' THEN
            readdata <= memory(
                TO_INTEGER(UNSIGNED(address(9 DOWNTO 2)))
            );
        ELSE
            readdata <= (OTHERS => 'Z');
        END IF;
    END PROCESS;

    -- Synchronous reset and write operation
    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN

            IF rst = '1' THEN

                FOR i IN 0 TO 255 LOOP
                    memory(i) <= (OTHERS => '0');
                END LOOP;

            ELSIF memwrite = '1' THEN

                memory(
                    TO_INTEGER(UNSIGNED(address(9 DOWNTO 2)))
                ) <= writedata;

            END IF;

        END IF;
    END PROCESS;

END ARCH;
