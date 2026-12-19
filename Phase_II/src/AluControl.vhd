
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY alu_control IS
    PORT (
        AluOp      : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
        opcode     : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct      : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        ALUControl : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END ENTITY alu_control;

ARCHITECTURE arch OF alu_control IS
BEGIN

    PROCESS(AluOp, opcode, funct)
    BEGIN

        ALUControl <= "0010"; -- Default: ADD

        CASE AluOp IS

            -- ADD: ADDI, LW, SW, LWR, JM, JALM
            WHEN "00" =>
                ALUControl <= "0010";

            -- SLTI and Branch instructions
            WHEN "01" =>
                IF opcode = "001010" THEN
                    ALUControl <= "0111"; -- SLT (SLTI)
                ELSE
                    ALUControl <= "0110"; -- SUB (Branches)
                END IF;

            -- R-Type instructions
            WHEN "10" =>
                IF opcode = "000000" THEN
                    CASE funct IS

                        WHEN "100000" =>
                            ALUControl <= "0010"; -- ADD

                        WHEN "100010" =>
                            ALUControl <= "0110"; -- SUB

                        WHEN "100100" =>
                            ALUControl <= "0000"; -- AND

                        WHEN "100101" =>
                            ALUControl <= "0001"; -- OR

                        WHEN "100111" =>
                            ALUControl <= "1100"; -- NOR

                        WHEN "100110" =>
                            ALUControl <= "0011"; -- XOR

                        WHEN "101010" =>
                            ALUControl <= "0111"; -- SLT

                        WHEN OTHERS =>
                            ALUControl <= "0010";

                    END CASE;
                END IF;

            -- Immediate logical instructions
            WHEN "11" =>
                CASE opcode IS

                    WHEN "001100" =>
                        ALUControl <= "0000"; -- ANDI

                    WHEN "001101" =>
                        ALUControl <= "0001"; -- ORI

                    WHEN "001110" =>
                        ALUControl <= "0011"; -- XORI

                    WHEN OTHERS =>
                        ALUControl <= "0010";

                END CASE;

            WHEN OTHERS =>
                ALUControl <= "0010";

        END CASE;

    END PROCESS;

END ARCH;
