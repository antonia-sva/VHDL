library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Datamem is
port(
    clk:in std_logic;
    we:in std_logic;
    addr:in integer range 0 to 15;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Datamem is
type mem_array is array(0 to 15) of std_logic_vector(31 downto 0);
signal ram:mem_array:=(others=>(others=>'0'));
begin
process(clk)
begin
if rising_edge(clk) then
    if we='1' then
        ram(addr)<=din;
    end if;
end if;
end process;
dout<=ram(addr);
end architecture;
