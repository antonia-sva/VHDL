library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Adder32 is
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sum:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Adder32 is
begin
sum<=std_logic_vector(unsigned(a)+unsigned(b));
end architecture;