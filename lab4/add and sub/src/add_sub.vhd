-------------------------------------------------------------------------------
-- Dr. Kaputa
-- synchronizer 3 bit example
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;      

entity add_sub is
  generic (
    bits    : integer := 4
  );
  port (
    clk     : in std_logic;
	reset   : in std_logic;
	flag    : in std_logic;
    a       : in  std_logic_vector(bits-1 downto 0);
    b       : in  std_logic_vector(bits-1 downto 0);
    cin     : in  std_logic;
    result  : out std_logic_vector(bits-1 downto 0);
    cout    : out std_logic
  );
end entity add_sub;

architecture beh of add_sub is

signal sum_temp   : std_logic_vector(bits downto 0);
signal cin_guard  : std_logic_vector(bits-1 downto 0) := (others => '0');
signal b_mod      : std_logic_vector(bits-1 downto 0);

begin

  b_mod     <= b xor (bits-1 downto 0 => flag);

  sum_temp  <= std_logic_vector(unsigned('0' & a) + unsigned('0' & b_mod) + unsigned(cin_guard & cin));
  result    <= sum_temp(bits-1 downto 0);
  cout      <= sum_temp(bits); -- Carry is the most significant bit
end beh;