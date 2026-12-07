library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Control_tb is
end entity;

architecture sim of Control_tb is
signal instr:std_logic_vector(31 downto 0);
signal reg_dst,alu_src,mem_to_reg,reg_write,mem_read,mem_write,branch:std_logic;
signal alu_op:std_logic_vector(1 downto 0);

component Control
port(
    instr:in std_logic_vector(31 downto 0);
    reg_dst:out std_logic;
    alu_src:out std_logic;
    mem_to_reg:out std_logic;
    reg_write:out std_logic;
    mem_read:out std_logic;
    mem_write:out std_logic;
    branch:out std_logic;
    alu_op:out std_logic_vector(1 downto 0)
);
end component;

begin
uut:Control port map(instr=>instr,reg_dst=>reg_dst,alu_src=>alu_src,mem_to_reg=>mem_to_reg,
    reg_write=>reg_write,mem_read=>mem_read,mem_write=>mem_write,branch=>branch,alu_op=>alu_op);

stimulus:process
begin
    instr<=x"20010004";wait for 10 ns; 
    instr<=x"ac860000";wait for 10 ns; 
    instr<=x"14a00001";wait for 10 ns;
    wait;
end process;
end architecture;
