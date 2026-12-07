library ieee;
use ieee.std_logic_1164.all;

entity Leftshift_tb is
end entity;

architecture sim of Leftshift_tb is
signal din,dout:std_logic_vector(31 downto 0);

component Leftshift
port(
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Leftshift port map(din=>din,dout=>dout);

stimulus:process
begin
    din<=x"0FFFFFFF";wait for 10 ns; 
    wait;
end process;
end architecture;