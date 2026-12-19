
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY tb_Datapath IS
END ENTITY tb_Datapath;

ARCHITECTURE sim OF tb_Datapath IS

    SIGNAL CLK       : STD_LOGIC := '0';
    SIGNAL RST       : STD_LOGIC := '1';
    SIGNAL Writedata : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL dataadr   : STD_LOGIC_VECTOR(31 DOWNTO 0);

BEGIN

    DUT : ENTITY work.Datapath
        PORT MAP (
            CLK       => CLK,
            RST       => RST,
            Writedata => Writedata,
            dataadr   => dataadr
        );

    -- 10 ns clock
    CLK <= NOT CLK AFTER 5 ns;

    PROCESS
    BEGIN
        RST <= '1';
        WAIT FOR 20 ns;
        RST <= '0';

        LOOP
            WAIT UNTIL FALLING_EDGE(CLK);

            IF dataadr = X"00000054" AND
               Writedata = X"00000007" THEN

                WAIT UNTIL RISING_EDGE(CLK);
                WAIT;
            END IF;
        END LOOP;

    END PROCESS;

END ARCHITECTURE sim;
