library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Control is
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
end entity;

architecture behavioral of Control is
signal opcode:std_logic_vector(5 downto 0);
begin
opcode<=instr(31 downto 26);

process(opcode)
begin
    case opcode is
        when "001000"=>
            reg_dst<='0';
            alu_src<='1';
            mem_to_reg<='0';
            reg_write<='1';
            mem_read<='0';
            mem_write<='0';
            branch<='0';
            alu_op<="00";
        when "101011"=>
            reg_dst<='X';
            alu_src<='1';
            mem_to_reg<='X';
            reg_write<='0';
            mem_read<='0';
            mem_write<='1';
            branch<='0';
            alu_op<="00";
        when "000101"=>
            reg_dst<='X';
            alu_src<='0';
            mem_to_reg<='X';
            reg_write<='0';
            mem_read<='0';
            mem_write<='0';
            branch<='1';
            alu_op<="01";
        when others=>
            reg_dst<='0';
            alu_src<='0';
            mem_to_reg<='0';
            reg_write<='0';
            mem_read<='0';
            mem_write<='0';
            branch<='0';
            alu_op<="00";
    end case;
end process;
end architecture;
