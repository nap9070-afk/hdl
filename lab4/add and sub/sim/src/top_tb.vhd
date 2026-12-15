-------------------------------------------------------------------------------
-- Natal Paredes
-- Top Level Test Bench
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top_tb is
end entity top_tb;

architecture arch of top_tb is

component top is
  port (
    clk               : in std_logic;
    reset             : in std_logic;
	input1            : in std_logic_vector(2 downto 0);
	input2            : in std_logic_vector(2 downto 0);
	add_btn           : in std_logic;
	sub_btn           : in std_logic;
	seven_seg_a       : out std_logic_vector(6 downto 0);
	seven_seg_b       : out std_logic_vector(6 downto 0);
	seven_seg_result  : out std_logic_vector(6 downto 0)
  );  
end component; 


constant period     : time := 20ns;                                              
signal clk          : std_logic := '0';
signal reset        : std_logic := '1';
signal input1       : std_logic_vector(2 downto 0) := "000";
signal input2       : std_logic_vector(2 downto 0) := "000";
signal add_btn      : std_logic := '0';
signal sub_btn      : std_logic := '0';
signal seven_seg_a  : std_logic_vector(6 downto 0);
signal seven_seg_b  : std_logic_vector(6 downto 0);
signal seven_seg_result : std_logic_vector(6 downto 0);


begin

sequential_tb: process
  begin
    wait until reset = '0';
	wait for period/2;
	
	add_btn <= '1';
	wait for period;
	for i in 0 to 7 loop
	  for j in 0 to 7 loop
	    input1 <= std_logic_vector(to_unsigned(i, 3));
		input2 <= std_logic_vector(to_unsigned(j, 3));
		wait for 20ns;
	  end loop;
	end loop;
	
	add_btn <= '0';
	sub_btn <= '1';
	wait for period;
	for i in 0 to 7 loop
	  for j in 0 to 7 loop
	    input1 <= std_logic_vector(to_unsigned(i, 3));
		input2 <= std_logic_vector(to_unsigned(j, 3));
		wait for 20ns;
	  end loop;
	end loop;
	
	add_btn <= '0';
	sub_btn <= '0';
	wait;
end process;
	

-- clock process
clock: process
  begin
    clk <= not clk;
    wait for period/2;
end process; 
 
-- reset process
async_reset: process
  begin
    wait for 2 * period;
    reset <= '0';
    wait;
end process; 
  
uut: top
  port map (
    clk              => clk,
    reset            => reset,
    input1           => input1,
    input2           => input2,
    add_btn          => add_btn,
    sub_btn          => sub_btn,
    seven_seg_a      => seven_seg_a,
    seven_seg_b      => seven_seg_b,
    seven_seg_result => seven_seg_result
  );
  
end arch;