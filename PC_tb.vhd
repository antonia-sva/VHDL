library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC_tb is
end entity;

architecture sim of Pc_tb is
signal clk:std_logic:='0';
signal we:std_logic;
signal din:std_logic_vector(31 downto 0);
signal dout:std_logic_vector(31 downto 0);

component PC
port(
    clk:in std_logic;
    we:in std_logic;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:PC port map(clk=>clk,we=>we,din=>din,dout=>dout);

clk_process:process
begin
    clk<='0';wait for 5 ns;
    clk<='1';wait for 5 ns;
end process;

stimulus:process
begin
    we<='1';din<=x"AAAACCCC";wait for 10 ns;
    din<=x"FFFFBBBB";wait for 10 ns;
    we<='0';wait for 10 ns;
    wait;
end process;
end architecture;
