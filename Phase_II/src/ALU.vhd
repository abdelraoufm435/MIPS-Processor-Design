LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU IS
    PORT (
        data1   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        data2   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        aluop   : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        dataout : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        -- C    : OUT STD_LOGIC;
        zflag   : OUT STD_LOGIC;
        nflag   : OUT STD_LOGIC;
        vflag   : OUT STD_LOGIC
    );
END ENTITY ALU;

ARCHITECTURE arch OF ALU IS
BEGIN

    PROCESS(data1, data2, aluop)
        VARIABLE res        : STD_LOGIC_VECTOR(31 DOWNTO 0);
        VARIABLE arith_ext  : UNSIGNED(32 DOWNTO 0);  -- full 32-bit add -> carry out
        VARIABLE low_sum    : UNSIGNED(31 DOWNTO 0);  -- low 31 bits only -> carry in to bit 31
        VARIABLE cin31      : STD_LOGIC;
        VARIABLE cout       : STD_LOGIC;
        VARIABLE overflow_v : STD_LOGIC;
    BEGIN
        res        := (OTHERS => '0');
        arith_ext  := (OTHERS => '0');
        low_sum    := (OTHERS => '0');
        cin31      := '0';
        cout       := '0';
        overflow_v := '0';

        CASE aluop IS
            WHEN "0000" => res := data1 AND data2;
            WHEN "0001" => res := data1 OR data2;

            WHEN "0010" =>  -- ADD
                arith_ext := RESIZE(UNSIGNED(data1), 33) + RESIZE(UNSIGNED(data2), 33);
                res       := STD_LOGIC_VECTOR(arith_ext(31 DOWNTO 0));
                cout      := arith_ext(32);

                low_sum   := UNSIGNED('0' & data1(30 DOWNTO 0))
                           + UNSIGNED('0' & data2(30 DOWNTO 0));
                cin31     := low_sum(31);

                overflow_v := cin31 XOR cout;

            WHEN "0011" => res := data1 XOR data2;

            WHEN "0110" =>  -- SUB  (a + ~b + 1)
                arith_ext := RESIZE(UNSIGNED(data1), 33)
                           + RESIZE(UNSIGNED(NOT data2), 33)
                           + TO_UNSIGNED(1, 33);
                res       := STD_LOGIC_VECTOR(arith_ext(31 DOWNTO 0));
                cout      := arith_ext(32);

                low_sum   := UNSIGNED('0' & data1(30 DOWNTO 0))
                           + UNSIGNED('0' & (NOT data2(30 DOWNTO 0)))
                           + 1;                      -- the +1 carry-in of the subtraction
                cin31     := low_sum(31);

                overflow_v := cin31 XOR cout;

            WHEN "1100" => res := data1 NOR data2;

            WHEN "0111" =>  -- SLT (signed)
                IF SIGNED(data1) < SIGNED(data2) THEN
                    res := x"00000001";
                ELSE
                    res := x"00000000";
                END IF;

            WHEN OTHERS => res := (OTHERS => '0');
        END CASE;

        dataout <= res;
        vflag   <= overflow_v;
        nflag   <= res(31);
        IF res = x"00000000" THEN
            zflag <= '1';
        ELSE
            zflag <= '0';
        END IF;
    END PROCESS;

END ARCHITECTURE arch;