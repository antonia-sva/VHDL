library ieee;
use ieee.std_logic_1164.all;

entity Leftshift is
port(
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Leftshift is
begin
dout<=din(29 downto 0)&"00";
end architecture;