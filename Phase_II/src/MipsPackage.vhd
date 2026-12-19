
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

PACKAGE MipsPackage IS

    TYPE reg_array IS ARRAY (0 TO 31)
        OF STD_LOGIC_VECTOR(31 DOWNTO 0);

    -- Adder
    COMPONENT Adder32
        PORT (
            A, B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            S    : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- Multiplexers
    COMPONENT mux4to1
        PORT (
            I0, I1, I2, I3 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            s              : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            y              : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

   COMPONENT mux4to1_5width
        PORT (
            I0, I1, I2, I3 : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
            s              : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            y              : OUT STD_LOGIC_VECTOR(4 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT mux
        PORT (
            I0, I1 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            S      : IN STD_LOGIC;
            y      : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;
    component branchcontrol
        PORT (
            branch : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            zflag  : IN STD_LOGIC;
            nflag  : IN STD_LOGIC;
            vflag  : IN STD_LOGIC;
            PC_src : OUT STD_LOGIC
        );
    END COMPONENT;
    COMPONENT mux32_5
        PORT (
            I : IN reg_array;
            S : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
            O : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT mux8to1
        PORT (
            I0, I1, I2, I3 : IN STD_LOGIC;
            I4, I5, I6, I7 : IN STD_LOGIC;
            S              : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            Y              : OUT STD_LOGIC
        );
    END COMPONENT;

    -- Decoder
    COMPONENT Decoder5_32_EN
        PORT (
            I  : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
            EN : IN STD_LOGIC;
            O  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;


    -- Register File
    COMPONENT Register_File
        PORT (
            clk, rst, write_ena : IN STD_LOGIC;
            write_sel, read_sel1, read_sel2 : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
            write_data : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            data1, data2 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- ALU
    COMPONENT ALU
        PORT (
            data1   : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            data2   : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            aluop   : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            dataout : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            zflag   : OUT STD_LOGIC;
            nflag   : OUT STD_LOGIC;
            vflag   : OUT STD_LOGIC
        );
    END COMPONENT;

    -- ALU Control
    COMPONENT alu_control
        PORT (
            AluOp      : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            opcode     : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
            funct      : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
            ALUControl : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    component control
    PORT (
        opcode   : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct    : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);

        RegDst   : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        AluSrc   : OUT STD_LOGIC;
        MemtoReg : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        RegWrite : OUT STD_LOGIC;
        MemRead  : OUT STD_LOGIC;
        MemWrite : OUT STD_LOGIC;
        Branch   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
        AluOp    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        jump     : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        sign_ext : OUT STD_LOGIC
    );
    END component;

    -- Program Counter
    COMPONENT PC
    PORT (
        clk       : IN STD_LOGIC;
        rst       : IN STD_LOGIC;
        PC_input  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        PC_output : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END COMPONENT;

    -- Instruction Memory
    COMPONENT Instruction_Memory
        PORT (
            address : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            instr   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT Instruction_Memory_Verification
        PORT (
            address : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            instr   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- Data Memory
    COMPONENT Data_Memory
        PORT (
            clk       : IN STD_LOGIC;
            rst       : IN STD_LOGIC;
            memread   : IN STD_LOGIC;
            memwrite  : IN STD_LOGIC;
            address   : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            writedata : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            readdata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- Sign Extension
    COMPONENT Extend
        PORT (
            input16  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
            sign_ext : IN STD_LOGIC;
            output32 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- Shift Left by 2
    COMPONENT Shift_Left_2
        PORT (
            input32  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            output32 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

END PACKAGE MipsPackage;
