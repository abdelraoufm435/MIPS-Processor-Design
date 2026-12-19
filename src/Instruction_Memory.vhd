
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Instruction_Memory IS
    PORT (
        address : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        instr   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END Instruction_Memory;

ARCHITECTURE arch OF Instruction_Memory IS

    TYPE memory_array IS ARRAY (0 TO 255)
        OF STD_LOGIC_VECTOR(31 DOWNTO 0);


SIGNAL memory : memory_array := (
    0  => x"20020005", -- 0x00: addi $2, $0, 5
    1  => x"2003000C", -- 0x04: addi $3, $0, 12
    2  => x"2067FFF7", -- 0x08: addi $7, $3, -9
    3  => x"00E22025", -- 0x0C: or $4, $7, $2
    4  => x"00642824", -- 0x10: and $5, $3, $4
    5  => x"00A42820", -- 0x14: add $5, $5, $4
    6  => x"10A7000A", -- 0x18: beq $5, $7, end
    7  => x"0064202A", -- 0x1C: slt $4, $3, $4
    8  => x"10800001", -- 0x20: beq $4, $0, around
    9  => x"20050000", -- 0x24: addi $5, $0, 0
    10 => x"00E2202A", -- 0x28: slt $4, $7, $2
    11 => x"00853820", -- 0x2C: add $7, $4, $5
    12 => x"00E23822", -- 0x30: sub $7, $7, $2
    13 => x"AC670044", -- 0x34: sw $7, 68($3)
    14 => x"8C020050", -- 0x38: lw $2, 80($0)
    15 => x"08000011", -- 0x3C: j end
    16 => x"20020001", -- 0x40: addi $2, $0, 1
    17 => x"AC020054", -- 0x44: sw $2, 84($0)
    OTHERS => (OTHERS => '0')
);


BEGIN

    instr <= memory(TO_INTEGER(UNSIGNED(address(9 DOWNTO 2))));

END arch;
