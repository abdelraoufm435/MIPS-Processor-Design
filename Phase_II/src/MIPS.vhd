LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use work.myPackage.all;

ENTITY MIPS IS
port (
    clk : in std_logic;
    regwrite : in std_logic;
    instr : in std_logic_vector(31 downto 0);
    aluoperation : in std_logic_vector(3 downto 0);
    zero : out std_logic;
    aluout : buffer std_logic_vector(31 downto 0)
);
END MIPS;

ARCHITECTURE Behavioral OF MIPS IS

    signal alu_in1 : std_logic_vector(31 downto 0);
    signal alu_in2 : std_logic_vector(31 downto 0);
    --signal alu_result : std_logic_vector(31 downto 0);

BEGIN

    r : Register_File port map (
        clk => clk,
        write_ena => regwrite,
        read_sel1 => instr(25 downto 21),
        read_sel2 => instr(20 downto 16),
        write_sel => instr(15 downto 11),
        write_data => aluout,
        data1 => alu_in1,
        data2 => alu_in2
    );

    a : ALU port map (
        data1 => alu_in1,
        data2 => alu_in2,
        aluop => aluoperation,
        dataout => aluout,
        zflag => zero
    );

    --aluout <= alu_result;

END Behavioral;