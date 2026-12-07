library ieee;
use ieee.std_logic_1164.all;

entity s5Mux2to1_tb is
end entity;

architecture sim of s5Mux2to1_tb is
signal a,b,y:std_logic_vector(4 downto 0);
signal sel:std_logic;

component s5Mux2to1
port(
    a:in std_logic_vector(4 downto 0);
    b:in std_logic_vector(4 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(4 downto 0)
);
end component;

begin
uut:s5Mux2to1 port map(a=>a,b=>b,sel=>sel,y=>y);

stimulus:process
begin
    a<="11100";b<="01010";sel<='1';wait for 10 ns; 
    a<="11100";b<="01011";sel<='0';wait for 10 ns; 
    wait;
end process;
end architecture;