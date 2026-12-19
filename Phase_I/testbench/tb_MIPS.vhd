-- tb_MIPS.vhd : the TESTBENCH that tests MIPS  (ASUsim VHDL Tool, 2026-11-26)

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY tb_MIPS IS
END tb_MIPS;

ARCHITECTURE sim OF tb_MIPS IS
    signal clk : std_logic;
    signal regwrite : std_logic;
    signal instr : std_logic_vector(31 downto 0) ;
    signal aluoperation : std_logic_vector(3 downto 0) ;
    signal zero : std_logic;
    signal aluout : std_logic_vector(31 downto 0);
    constant clk_period : time := 10 ns;
BEGIN
    uut: ENTITY work.MIPS
        port map (
            clk => clk,
            regwrite => regwrite,
            instr => instr,
            aluoperation => aluoperation,
            zero => zero,
            aluout => aluout
        );
    
    clk_process : process
    begin
        clk <= '0';
    wait for clk_period/2;
        clk <= '1';
    wait for clk_period/2;
    end process;

    stimulus: PROCESS
    BEGIN
 -- Wait for clock initialization
        WAIT FOR clk_period;
    -- $0  = 0           (00000000)
    -- $1  = 1           (00000001)
    -- $2  = 2           (00000002)
    -- $5  = -10         (FFFFFFF6)
    -- $6  = -5          (FFFFFFFB)
    -- $7  = 20          (00000014)
    -- $8  = 2147483647  (7FFFFFFF)
    -- $9  = 1           (00000001)
    -- $10 = -1          (FFFFFFFF)
    -- $11 = AAAAAAAA    (Alternating bits)
    -- $12 = 55555555    (Alternating bits)
    -- $13 = -2147483648 (80000000)

    
    ------------------------------------------------------------
    -- 1. Test cases for AND (aluoperation = "0000")
    ------------------------------------------------------------

        -- base case
        -- and $14, $1, $2
        -- expected output = 0
        instr <= x"00227024";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing same operands
        -- and $15, $1, $1
        -- expected output = 1
        instr <= x"00217824";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing complementary alternating bits
        -- and $16, $11, $12
        -- expected output = 0
        instr <= x"016C8024";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- Testing AND with all ones (identity property)
        -- and $17, $10, $8
        -- $10 = 0xFFFFFFFF, $8 = 0x7FFFFFFF
        -- Expected output = 0x7FFFFFFF
        instr <= x"01488824";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative numbers
        -- and $18, $5, $6
        -- expected output = 0xFFFFFFF2 (-14)
        instr <= x"00A69024";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing zero register
        -- and $19, $0, $10
        -- expected output = 0
        instr <= x"000A9824";
        aluoperation <= "0000";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 2. Test cases for OR (aluoperation = "0001")
    ------------------------------------------------------------

        -- base case
        -- or $14, $1, $2
        -- expected output = 3
        instr <= x"00227025";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing complementary alternating bits
        -- or $18, $11, $12
        -- expected output = 0xFFFFFFFF
        instr <= x"016C9025";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative number with positive number
        -- or $16, $10, $1
        -- expected output = 0xFFFFFFFF (-1)
        instr <= x"01418025";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing zero register
        -- or $17, $0, $10
        -- expected output = 0xFFFFFFFF (-1)
        instr <= x"000A8825";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative numbers
        -- or $18, $5, $6
        -- expected output = 0xFFFFFFFF (-1)
        instr <= x"00A69025";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- OR Test 2: Read from register $0 (report-aligned case)
        -- Special case: Read from $0 using OR
        -- OR $19, $0, $7
        -- $0 = 0x00000000, $7 = 0x00000014
        -- Expected ALU output = 0x00000014
        -- Expected zero = '0'; $19 receives 0x00000014
        -- Correct ALU operation is "0001" (OR).
        instr <= x"00079825";
        aluoperation <= "0001";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 3. Test cases for ADDITION (aluoperation = "0010")
    ------------------------------------------------------------

        -- base case
        -- add $3, $1, $2
        -- expected output = 3
        instr <= x"00221820";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- $zero handling
        -- add $0, $1, $2
        -- expected ALU output = 3
        -- $0 must remain 0
        instr <= x"00220020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing $zero as source
        -- add $4, $1, $0
        -- expected output = 1
        instr <= x"00202020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative + negative
        -- add $14, $5, $6
        -- expected output = -15 (0xFFFFFFF1)
        instr <= x"00A67020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative + positive (report-aligned case)
        -- add $20, $5, $7
        -- expected output = 10 (0x0000000A)
        instr <= x"00A7A020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive + negative
        -- add $16, $7, $5
        -- expected output = 10 (0x0000000A)
        instr <= x"00E58020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive overflow (report-aligned case)
        -- add $21, $8, $1
        -- expected output = 0x80000000
        instr <= x"0101A820";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- ADD Test 1: Small positive operands (report-aligned case)
        -- ADD $14, $1, $2
        -- Expected ALU output = 0x00000003
        instr <= x"00227020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- ADD Test 4: Result equal to zero (report-aligned case)
        -- ADD $22, $1, $10
        -- 1 + (-1) = 0
        -- Expected ALU output = 0x00000000; zero = '1'
        instr <= x"002AB020";
        aluoperation <= "0010";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 4. Test cases for SUBTRACTION (aluoperation = "0110")
    ------------------------------------------------------------

        -- base case
        -- sub $14, $2, $1
        -- expected output = 1
        instr <= x"00417022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative result
        -- sub $15, $1, $2
        -- expected output = -1 (0xFFFFFFFF)
        instr <= x"00227822";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative - negative
        -- sub $16, $5, $6
        -- expected output = -5 (0xFFFFFFFB)
        instr <= x"00A68022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative - negative (report-aligned case)
        -- sub $24, $6, $5
        -- expected output = 5 (0x00000005)
        instr <= x"00C5C022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive - negative
        -- sub $18, $7, $5
        -- expected output = 30 (0x0000001E)
        instr <= x"00E59022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative - positive
        -- sub $19, $5, $7
        -- expected output = -30 (0xFFFFFFE2)
        instr <= x"00A79822";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing equal operands
        -- sub $20, $1, $1
        -- expected output = 0
        instr <= x"0021A022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing maximum signed integer
        -- sub $21, $8, $9
        -- expected output = 2147483646 (0x7FFFFFFE)
        instr <= x"0109A822";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative overflow (report-aligned case)
        -- sub $25, $13, $1
        -- expected output = 0x7FFFFFFF
        instr <= x"01A1C822";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- SUB Test 1: Positive result (report-aligned case)
        -- SUB $23, $7, $2
        -- 20 - 2 = 18
        -- Expected ALU output = 0x00000012
        instr <= x"00E2B822";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- SUB Test 4: Equal operands (report-aligned case)
        -- SUB $26, $9, $1
        -- 1 - 1 = 0
        -- Expected ALU output = 0x00000000; zero = '1'
        instr <= x"0121D022";
        aluoperation <= "0110";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 5. Test cases for NOR (aluoperation = "1100")
    ------------------------------------------------------------

        -- testing complementary alternating bits (report-aligned case)
        -- nor $27, $11, $12
        -- expected output = 0
        instr <= x"016CD827";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing zero operands
        -- nor $15, $0, $0
        -- expected output = 0xFFFFFFFF
        instr <= x"00007827";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing all ones
        -- nor $16, $10, $1
        -- expected output = 0
        instr <= x"01418027";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive operands (report-aligned case)
        -- nor $28, $1, $2
        -- expected output = 0xFFFFFFFC
        instr <= x"0022E027";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative operands
        -- nor $18, $5, $6
        -- expected output = 0
        instr <= x"00A69027";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing zero with positive number
        -- nor $19, $0, $1
        -- expected output = 0xFFFFFFFE
        instr <= x"00019827";
        aluoperation <= "1100";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 6. Test cases for SLT (signed comparison, aluoperation = "0111")
    ------------------------------------------------------------

        -- testing negative < positive (report-aligned case)
        -- slt $15, $5, $1
        -- expected output = 1
        instr <= x"00A1782A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive < negative
        -- slt $15, $1, $5
        -- expected output = 0
        instr <= x"0025782A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative < negative
        -- slt $16, $5, $6
        -- expected output = 1
        instr <= x"00A6802A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing negative > negative
        -- slt $17, $6, $5
        -- expected output = 0
        instr <= x"00C5882A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive < positive
        -- slt $18, $1, $2
        -- expected output = 1
        instr <= x"0022902A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing positive > positive
        -- slt $19, $2, $1
        -- expected output = 0
        instr <= x"0041982A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing equal operands
        -- slt $20, $1, $1
        -- expected output = 0
        instr <= x"0021A02A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing minimum signed integer
        -- slt $21, $13, $5
        -- expected output = 1
        instr <= x"01A5A82A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing maximum signed integer
        -- slt $22, $8, $13
        -- expected output = 0
        instr <= x"010DB02A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- testing zero < positive
        -- slt $23, $0, $1
        -- expected output = 1
        instr <= x"0001B82A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- SLT Test 2: Positive is not less than negative (report-aligned case)
        -- SLT $29, $1, $5
        -- Expected ALU output = 0; zero = '1'
        instr <= x"0025E82A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- SLT Test 3: Minimum signed value versus maximum signed value (report-aligned case)
        -- SLT $30, $13, $8
        -- -2147483648 < 2147483647
        -- Expected ALU output = 1; zero = '0'
        instr <= x"01A8F02A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;

        -- SLT Test 4: Equal operands (report-aligned case)
        -- SLT $31, $1, $9
        -- 1 < 1 is false
        -- Expected ALU output = 0; zero = '1'
        instr <= x"0029F82A";
        aluoperation <= "0111";
        regwrite <= '1';
        WAIT FOR clk_period;


    ------------------------------------------------------------
    -- 7. Register-write tests (regwrite = '0')
    ------------------------------------------------------------

        -- testing regwrite disabled
        -- $3 currently contains 3 from the previous ADD test
        -- add $3, $1, $1
        -- ALU output = 2
        -- expected $3 = 3
        instr <= x"00211820";
        aluoperation <= "0010";
        regwrite <= '0';
        WAIT FOR clk_period;

        -- Special case: regwrite = 0 (report-aligned case)
        -- ADD $9, $1, $2
        -- ALU output = 3, but $9 must retain its initial value 1.
        instr <= x"00224820";
        aluoperation <= "0010";
        regwrite <= '0';
        WAIT FOR clk_period;

        wait;
    END PROCESS;
END sim;
