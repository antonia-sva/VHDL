library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Imen_tb is
end entity;

architecture sim of Imen_tb is
signal clk:std_logic:='0';
signal we:std_logic;
signal addr:integer range 0 to 15;
signal din:std_logic_vector(31 downto 0);
signal dout:std_logic_vector(31 downto 0);

component Imen
port(
    clk:in std_logic;
    we:in std_logic;
    addr:in integer range 0 to 15;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Imen port map(clk=>clk,we=>we,addr=>addr,din=>din,dout=>dout);

clk_process:process
begin
    clk<='0';wait for 5 ns;
    clk<='1';wait for 5 ns;
end process;

stimulus:process
begin
    we<='1';addr<=0;din<=x"00000001";wait for 10 ns;
    we<='0';addr<=4;wait for 10 ns;
    wait;
end process;
end architecture;
