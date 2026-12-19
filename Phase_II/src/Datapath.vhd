LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use work.MipsPackage.all;

ENTITY Datapath IS
    PORT (
        CLK       : IN  STD_LOGIC;
        RST       : IN  STD_LOGIC;
        Writedata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        dataadr   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END ENTITY Datapath;


ARCHITECTURE arch OF Datapath IS

    SIGNAL PC_input, PC_output, PC_plus_4 : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL instr : STD_LOGIC_VECTOR(31 DOWNTO 0);

    SIGNAL AluSrc, RegWrite, MemRead, MemWrite : STD_LOGIC;
    SIGNAL RegDst, MemtoReg, jump : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL Branch : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL AluOp : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL sign_ext : STD_LOGIC;

    SIGNAL write_register : STD_LOGIC_VECTOR(4 DOWNTO 0);
    SIGNAL extended, branch_address_shifted : STD_LOGIC_VECTOR(31 DOWNTO 0);

    SIGNAL rs, rt, rd : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL ALUControl : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL alulower : STD_LOGIC_VECTOR(31 DOWNTO 0);

    SIGNAL zflag, nflag, vflag : STD_LOGIC;
    SIGNAL BranchAdder_out : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL aluresult : STD_LOGIC_VECTOR(31 DOWNTO 0);

    SIGNAL memread_data : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL PC_src : STD_LOGIC;
    SIGNAL pcsrcoutput : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL jumped : STD_LOGIC_VECTOR(31 DOWNTO 0);

BEGIN

    ----------------------------------------------------------------
    -- COLUMN 1: PROGRAM COUNTER
    ----------------------------------------------------------------

    programc : PC
        PORT MAP (
            clk       => CLK,
            rst       => RST,
            PC_input  => PC_input,
            PC_output => PC_output
        );


    ----------------------------------------------------------------
    -- COLUMN 2: PC+4 ADDER AND INSTRUCTION MEMORY
    ----------------------------------------------------------------

    PCAdder : Adder32
        PORT MAP (
            A => PC_output,
            B => "00000000000000000000000000000100",
            S => PC_plus_4
        );

    IM : Instruction_Memory
        PORT MAP (
            address => PC_output,
            instr   => instr
        );

    -- IM : Instruction_Memory_Verification    
    --     PORT MAP (
    --         address => PC_output,
    --         instr   => instr
    --     );

    ----------------------------------------------------------------
    -- COLUMN 3: CONTROL, REGISTER DESTINATION, REGISTER FILE, EXTEND
    ----------------------------------------------------------------

    controlunit : control
        PORT MAP (
            opcode   => instr(31 DOWNTO 26),
            funct    => instr(5 DOWNTO 0),
            RegDst   => RegDst,
            AluSrc   => AluSrc,
            MemtoReg => MemtoReg,
            RegWrite => RegWrite,
            MemRead  => MemRead,
            MemWrite => MemWrite,
            Branch   => Branch,
            AluOp    => AluOp,
            jump     => jump,
            sign_ext => sign_ext
        );

    RegDestination : mux4to1_5width
        PORT MAP (
            I0 => instr(20 DOWNTO 16),
            I1 => instr(15 DOWNTO 11),
            I2 => "11111",
            I3 => (OTHERS => 'Z'),
            S  => RegDst,
            Y  => write_register
        );

    RF : Register_File
        PORT MAP (
            clk       => CLK,
            rst       => RST,
            write_ena => RegWrite,
            write_sel => write_register,
            read_sel1 => instr(25 DOWNTO 21),
            read_sel2 => instr(20 DOWNTO 16),
            write_data => rd,
            data1     => rs,
            data2     => rt
        );

    Extendunit : Extend
        PORT MAP (
            input16  => instr(15 DOWNTO 0),
            output32 => extended,
            sign_ext => sign_ext
        );


    ----------------------------------------------------------------
    -- COLUMN 4: SHIFT, ALU CONTROL AND ALU SOURCE MUX
    ----------------------------------------------------------------

    -- Branch offset shift-left-2
    Branchshift : shift_left_2
        PORT MAP (
            input32  => extended,
            output32 => branch_address_shifted
        );

    -- Jump target formation (implicit shift-left-2 by appending "00")
    jumped <= PC_plus_4(31 DOWNTO 28) &
              instr(25 DOWNTO 0) &
              "00";

    AluController : alu_control
        PORT MAP (
            AluOp      => AluOp,
            opcode     => instr(31 DOWNTO 26),
            funct      => instr(5 DOWNTO 0),
            ALUControl => ALUControl
        );

    alusrcB : mux
        PORT MAP (
            I0 => rt,
            I1 => extended,
            S  => AluSrc,
            Y  => alulower
        );


    ----------------------------------------------------------------
    -- COLUMN 5: BRANCH ADDER AND ALU
    ----------------------------------------------------------------

    BranchAdder : Adder32
        PORT MAP (
            A => PC_plus_4,
            B => branch_address_shifted,
            S => BranchAdder_out
        );

    ALUunit : ALU
        PORT MAP (
            data1   => rs,
            data2   => alulower,
            aluop   => ALUControl,
            dataout => aluresult,
            zflag   => zflag,
            nflag   => nflag,
            vflag   => vflag
        );


    ----------------------------------------------------------------
    -- COLUMN 6: BRANCH CONTROL AND DATA MEMORY
    ----------------------------------------------------------------

    branchcontrolunit : branchcontrol
        PORT MAP (
            branch => Branch,
            zflag  => zflag,
            nflag  => nflag,
            vflag  => vflag,
            PC_src => PC_src
        );

    DM : Data_Memory
        PORT MAP (
            clk       => CLK,
            rst       => RST,
            address   => aluresult,
            writedata => rt,
            readdata  => memread_data,
            memwrite  => MemWrite,
            memread   => MemRead
        );


    ----------------------------------------------------------------
    -- COLUMN 7: NEXT-PC SELECTION AND WRITE-BACK MULTIPLEXERS
    ----------------------------------------------------------------

    -- Select sequential PC or branch target
    pcSrc : mux
        PORT MAP (
            I0 => PC_plus_4,
            I1 => BranchAdder_out,
            S  => PC_src,
            Y  => pcsrcoutput
        );

    -- Select normal, direct jump, register jump or memory jump
    PCmux : mux4to1
        PORT MAP (
            I0 => pcsrcoutput,
            I1 => jumped,
            I2 => rs,
            I3 => memread_data,
            S  => jump,
            Y  => PC_input
        );

    -- Write-back selection
    MemtoRegister : mux4to1
        PORT MAP (
            I0 => aluresult,
            I1 => memread_data,
            I2 => PC_plus_4,
            I3 => (OTHERS => 'Z'),
            S  => MemtoReg,
            Y  => rd
        );


    ----------------------------------------------------------------
    -- OUTPUT CONNECTIONS
    ----------------------------------------------------------------

    Writedata <= rt;
    dataadr   <= aluresult;

END ARCHITECTURE arch;
