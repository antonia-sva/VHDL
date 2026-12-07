library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Signextension is
port(
    din:in std_logic_vector(15 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Signextension is
begin
dout<=std_logic_vector(resize(signed(din),32));
end architecture;