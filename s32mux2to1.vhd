library ieee;
use ieee.std_logic_1164.all;

entity s32mux2to1 is
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of s32mux2to1 is
begin
y<=b when sel='1' else a;
end architecture;