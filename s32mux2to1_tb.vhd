library ieee;
use ieee.std_logic_1164.all;

entity s32mux2to1_tb is
end entity;

architecture sim of s32mux2to1_tb is
signal a,b,y:std_logic_vector(31 downto 0);
signal sel:std_logic;

component s32mux2to1
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:s32mux2to1 port map(a=>a,b=>b,sel=>sel,y=>y);

stimulus:process
begin
    a<=x"CCCCCCCC";b<=x"BBBBBBBB";sel<='1';wait for 10 ns;
    sel<='0';wait for 10 ns; 
    wait;
end process;
end architecture;