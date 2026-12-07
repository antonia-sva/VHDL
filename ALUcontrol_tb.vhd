library ieee;
use ieee.std_logic_1164.all;

entity ALUControl_tb is
end entity;

architecture sim of ALUControl_tb is
signal alu_op:std_logic_vector(1 downto 0);
signal funct:std_logic_vector(5 downto 0);
signal alu_ctrl:std_logic_vector(3 downto 0);

component ALUControl
port(
    alu_op:in std_logic_vector(1 downto 0);
    funct:in std_logic_vector(5 downto 0);
    alu_ctrl:out std_logic_vector(3 downto 0)
);
end component;

begin
uut:ALUControl port map(alu_op=>alu_op,funct=>funct,alu_ctrl=>alu_ctrl);

stimulus:process
begin
    funct<="100000";alu_op<="10";wait for 10 ns; 
    funct<="100010";alu_op<="10";wait for 10 ns; 
    funct<="111111";alu_op<="00";wait for 10 ns; 
    funct<="111111";alu_op<="01";wait for 10 ns; 
    wait;
end process;
end architecture;
