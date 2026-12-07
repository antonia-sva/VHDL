library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Signextension_tb is
end entity;

architecture sim of Signextension_tb is
signal din:std_logic_vector(15 downto 0);
signal dout:std_logic_vector(31 downto 0);

component Signextension
port(
    din:in std_logic_vector(15 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Signextension port map(din=>din,dout=>dout);

stimulus:process
begin
    din<=x"FAAA";wait for 10 ns;
    din<=x"AFFF";wait for 10 ns; 
    wait;
end process;
end architecture;