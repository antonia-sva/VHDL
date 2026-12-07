library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Adder32_tb is
end entity;

architecture sim of Adder32_tb is
signal a,b,sum:std_logic_vector(31 downto 0);

component Adder32
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sum:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Adder32 port map(a=>a,b=>b,sum=>sum);

stimulus:process
begin
    a<=x"CCCCCCCC";b<=x"BBBBBBBB";wait for 10 ns; 
    a<=x"BBBBBBBB";b<=x"55555556";wait for 10 ns; 
    wait;
end process;
end architecture;