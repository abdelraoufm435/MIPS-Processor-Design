
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use work.myPackage.all;
use IEEE.numeric_std.all;

    ENTITY Register_File IS
        port (

            clk,write_ena : in STD_LOGIC;
            write_sel, read_sel1,read_sel2 : in STD_LOGIC_VECTOR(4 downto 0);
            write_data : in STD_LOGIC_VECTOR(31 downto 0);
            data1 : out STD_LOGIC_VECTOR(31 downto 0);
            data2 : out STD_LOGIC_VECTOR(31 downto 0)
        );
END Register_File;


ARCHITECTURE arch OF Register_File IS

    signal registers : reg_array := (
        0  => x"00000000",
        1  => x"00000001",
        2  => x"00000002",
        5  => x"FFFFFFF6",
        6  => x"FFFFFFFB",
        7  => x"00000014",
        8  => x"7FFFFFFF",
        9  => x"00000001",
        10 => x"FFFFFFFF",
        11 => x"AAAAAAAA",
        12 => x"55555555",
        13 => x"80000000",
        others => (others => 'U')
    );

    signal decoder_enable : std_logic_vector(31 downto 0);

begin

    -- Decoder
    d : Decoder5_32_EN
        port map (
            EN => write_ena,
            I  => write_sel,
            O  => decoder_enable
        );

    -- Synchronous write
    process(clk)
    begin
        if rising_edge(clk) then
            for i in 1 to 31 loop
                if decoder_enable(i) = '1' then
                    registers(i) <= write_data;
                end if;
            end loop;
        end if;
    end process;

    -- Read multiplexers
    m1 : mux32_5
        port map (
            I => registers,
            S => read_sel1,
            O => data1
        );

    m2 : mux32_5
        port map (
            I => registers,
            S => read_sel2,
            O => data2
        );

end arch;
 