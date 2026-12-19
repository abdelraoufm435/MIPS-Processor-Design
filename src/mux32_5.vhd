-- mux32_5.vhd : the CIRCUIT (design) file  (ASUsim VHDL Tool, 2026-11-19)

-- LIBRARY : the ready-made types we use (STD_LOGIC = one bit: '0' / '1')
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
use work.MipsPackage.all;
-- ENTITY : the outside of the circuit = its input and output pins

ENTITY mux32_5 IS
    PORT (
        I : IN reg_array;
        S : IN STD_LOGIC_VECTOR(4 DOWNTO 0);
        O : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );

END mux32_5;

-- ARCHITECTURE : the inside of the circuit = what it does
ARCHITECTURE Behavioral OF mux32_5 IS
BEGIN
O <= I(to_integer(unsigned(S)));

END Behavioral;
