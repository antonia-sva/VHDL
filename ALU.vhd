library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU is
port(
    a,b : in std_logic_vector(7 downto 0);
    c : in std_logic;
    result : out std_logic_vector(7 downto 0)
);
end ALU;

architecture behavioral of ALU is
begin
process(a,b,c)
begin
    if c = '0' then
        result <= std_logic_vector(unsigned(a) + unsigned(b));
    else
        result <= std_logic_vector(unsigned(a) - unsigned(b));
    end if;
end process;
end architecture;