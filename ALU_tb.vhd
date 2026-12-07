library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_tb is
end ALU_tb;

architecture behavioral of ALU_tb is
component ALU is port( 
a,b :in std_logic_vector(7 downto 0);
c: in std_logic;
result: out std_logic_vector(7 downto 0)
);
end component;

signal a1,b1 :std_logic_vector(7 downto 0);
signal c1: std_logic;
signal result1: std_logic_vector(7 downto 0);

begin
M1: ALU port map(a=>a1,b=>b1,c=>c1,result=>result1);
process
begin

a1<="00000111";
b1<="11111101";
c1<= '0';
wait for 10 ns;

a1<="00000110";
b1<="11111010";
c1<='0';
wait for 10 ns;

a1<="00000101";
b1<="00001000";
c1<='1';
wait for 10 ns;

wait;
end process;
end architecture;