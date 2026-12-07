library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Imen is
port(
    clk:in std_logic;
    we:in std_logic;
    addr:in integer range 0 to 15;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Imen is
type mem_array is array(0 to 15) of std_logic_vector(31 downto 0);
signal rom:mem_array:=(others=>(others=>'0'));
begin
process(clk)
begin
if rising_edge(clk) then
    if we='1' then
        rom(addr)<=din;
    end if;
end if;
end process;
dout<=rom(addr);
end architecture;
