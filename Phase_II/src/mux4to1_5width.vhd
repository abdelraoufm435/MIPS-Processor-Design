
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4to1_5width is
    port (
        I0, I1, I2, I3 : in STD_LOGIC_VECTOR(4 downto 0);
        s : in STD_LOGIC_VECTOR(1 downto 0);
        y : out STD_LOGIC_VECTOR(4 downto 0)
    );
end mux4to1_5width;

architecture behavioral of mux4to1_5width is
begin

    with s select
        y <= I0 when "00",
             I1 when "01",
             I2 when "10",
             I3 when "11",
             "00000" when others;

end behavioral;
