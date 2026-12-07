library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is
port(
    clk:in std_logic;
    we:in std_logic;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of PC is
signal reg:std_logic_vector(31 downto 0):=(others=>'0');
begin
process(clk)
begin
if rising_edge(clk) then
    if we='1' then
        reg<=din;
    end if;
end if;
end process;
dout<=reg;
end architecture;
