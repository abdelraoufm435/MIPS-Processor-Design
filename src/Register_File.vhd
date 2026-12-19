
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE work.MipsPackage.all;

ENTITY Register_File IS
    PORT (
        clk, rst, write_ena : IN STD_LOGIC;
        write_sel, read_sel1, read_sel2 :IN STD_LOGIC_VECTOR(4 DOWNTO 0);
        write_data : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        data1 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        data2 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Register_File;

ARCHITECTURE arch OF Register_File IS

    SIGNAL registers : reg_array :=
        (OTHERS => (OTHERS => '0'));

    SIGNAL decoder_enable : STD_LOGIC_VECTOR(31 DOWNTO 0);

BEGIN

    d : Decoder5_32_EN PORT MAP (
        EN => write_ena,
        I  => write_sel,
        O  => decoder_enable
    );

    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN

            IF rst = '1' THEN

                FOR i IN 0 TO 31 LOOP
                    registers(i) <= (OTHERS => '0');
                END LOOP;

            ELSE

                FOR i IN 1 TO 31 LOOP
                    IF decoder_enable(i) = '1' THEN
                        registers(i) <= write_data;
                    END IF;
                END LOOP;

            END IF;

        END IF;
    END PROCESS;

    m1 : mux32_5 PORT MAP (
        I => registers,
        S => read_sel1,
        O => data1
    );

    m2 : mux32_5 PORT MAP (
        I => registers,
        S => read_sel2,
        O => data2
    );

END arch;
