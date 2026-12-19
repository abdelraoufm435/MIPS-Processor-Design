library ieee;
use ieee.std_logic_1164.all;

package myPackage is

type reg_array is array (0 to 31) of std_logic_vector(31 downto 0) ;

  component flopr is
    generic (n : natural := 32);
    port (
      clk, rst : in std_logic;
      d        : in std_logic_vector(n - 1 downto 0);
      q        : out std_logic_vector(n - 1 downto 0)
    );
  end component;
  component and_gate
    port (
      a : in std_logic_vector(31 downto 0);
      b : in std_logic_vector(31 downto 0);
      x : out std_logic_vector(31 downto 0)
    );
  end component;
  component or_gate
    port (
      a : in std_logic_vector(31 downto 0);
      b : in std_logic_vector(31 downto 0);
      x : out std_logic_vector(31 downto 0)
    );
  end component;
  component add_sub
    port (
      A, B            : in std_logic_vector(31 downto 0);
      Cin             : in std_logic;
      S               : out std_logic_vector(31 downto 0);
      Carry, overflow : out std_logic
    );
  end component;
  component mux4to1
    port (
      I0, I1, I2, I3 : in std_logic_vector(31 downto 0);
      s              : in std_logic_vector(1 downto 0);
      y              : out std_logic_vector(31 downto 0)
    );
  end component;
  component mux
    port(
      I0, I1 : in std_logic_vector(31 downto 0);
      S  : in std_logic;
      y    : out std_logic_vector(31 downto 0)
    );
    end component;
    component clock
    generic (
        clk_period : time := 10 ns
    );
    port (
        clk : buffer std_logic
    );
    end component;
    component Decoder5_32_EN
      port (
        I : in std_logic_vector(4 downto 0);
        EN : in std_logic;
        O : out std_logic_vector(31 downto 0)
      );
      end component;
      component Register32
        generic (n : natural := 32);
        port (
          clk, EN : in std_logic;
          d       : in std_logic_vector(n - 1 downto 0);
          q       : out std_logic_vector(n - 1 downto 0)
        );
      end component;
      component mux32_5
        port (
            I : IN reg_array;
            S : IN STD_LOGIC_VECTOR(4 downto 0);
            O : OUT STD_LOGIC_VECTOR(31 downto 0)
        );
      end component;
        component Register_File
          port (
              clk,write_ena : in STD_LOGIC;
              write_sel, read_sel1,read_sel2 : in STD_LOGIC_VECTOR(4 downto 0);
              write_data : in STD_LOGIC_VECTOR(31 downto 0);
              data1 : out STD_LOGIC_VECTOR(31 downto 0);
              data2 : out STD_LOGIC_VECTOR(31 downto 0)
          );
      end component;
      component ALU
        port (
            data1  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            data2  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            aluop  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
            dataout: OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            zflag  : OUT STD_LOGIC
        );
      end component;
end package;
