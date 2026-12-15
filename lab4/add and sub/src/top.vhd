-------------------------------------------------------------------------------
-- Dr. Kaputa
-- synchronizer 3 bit example
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;      

entity top is 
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
end entity top;

architecture arch of top is

signal a_sync         : std_logic_vector(2 downto 0);
signal b_sync         : std_logic_vector(2 downto 0);
signal a_four_bit     : std_logic_vector(3 downto 0);
signal b_four_bit     : std_logic_vector(3 downto 0);
signal result         : std_logic_vector(3 downto 0);
signal add_flag       : std_logic;
signal sub_flag       : std_logic;
signal flag           : std_logic;

component synchronizer_3bit is
  port  (
    clk               : in std_logic;
	reset             : in std_logic;
	async_in          : in std_logic_vector(2 downto 0);
	sync_out          : out std_logic_vector(2 downto 0)
  );
end component;

component rising_edge_synchronizer is
  port (
    clk               : in std_logic;
	reset             : in std_logic;
	input             : in std_logic;
	edge              : out std_logic
  );
end component;

component seven_seg is
  port (
    clk               : in std_logic;
	reset             : in std_logic;
	bcd               : in std_logic_vector(3 downto 0);
	seven_seg_out     : out std_logic_vector(6 downto 0)
  );
end component;

component add_sub is 
  generic (
    bits    : integer := 4
  );
  port (
    clk               : in std_logic;
	reset             : in std_logic;
	flag              : in std_logic;
	a                 : in std_logic_vector(3 downto 0);
	b                 : in std_logic_vector(3 downto 0);
	cin               : in std_logic;
	result            : out std_logic_vector(3 downto 0);
	cout              : out std_logic
  );
end component;

begin
	
	
	process(clk, add_flag, sub_flag)
	begin
	  if rising_edge(clk)then
        if add_flag = '1'then
          flag <= '0';
		elsif sub_flag = '1'then
		  flag <= '1';
		end if;
	  end if;
	end process;
	
uut1: synchronizer_3bit
  port map(
    clk => clk,
    reset => reset,	
	async_in => input1,
	sync_out => a_sync
  );
  
uut2: synchronizer_3bit
  port map(
    clk => clk,
    reset => reset,
	async_in => input2,
	sync_out => b_sync
  );
  
a_four_bit <= "0" & a_sync;
b_four_bit <= "0" & b_sync;

uut_add_sync: rising_edge_synchronizer
  port map(
    clk => clk,
    reset => reset,
	input => add_btn,
	edge => add_flag
  );
  
uut_sub_sync: rising_edge_synchronizer
  port map(
    clk => clk,
    reset => reset,
	input => sub_btn,
	edge => sub_flag
  );
  
uut3: add_sub
  generic map (
    bits => 4
  )
  port map(
    clk => clk,
    reset => reset,
	flag => flag,
	a => a_four_bit,
	b => b_four_bit,
	cin => flag,
	result => result,
	cout => open
  );
  
uut4_sev_seg_left: seven_seg
  port map(
    clk            => clk,
    reset          => reset,
    bcd            => a_four_bit,
    seven_seg_out  => seven_seg_a
  );
  
uut5_sev_seg_mid: seven_seg
  port map(
    clk            => clk,
    reset          => reset,
    bcd            => b_four_bit,
    seven_seg_out  => seven_seg_b
  );

uut6_sev_seg_result: seven_seg
  port map(
    clk            => clk,
    reset          => reset,
    bcd            => result,
    seven_seg_out  => seven_seg_result
  );
end arch; 