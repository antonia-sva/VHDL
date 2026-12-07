library ieee;
use ieee.std_logic_1164.all;

entity ALUControl is
port(
    alu_op:in std_logic_vector(1 downto 0);
    funct:in std_logic_vector(5 downto 0);
    alu_ctrl:out std_logic_vector(3 downto 0)
);
end entity;

architecture behavioral of ALUControl is
begin
process(alu_op,funct)
begin
    case alu_op is
        when "00"=>
            alu_ctrl<="0010"; 
        when "01"=>
            alu_ctrl<="0110"; 
        when "10"=>
            case funct is
                when "100000"=>
                    alu_ctrl<="0010"; 
                when "100010"=>
                    alu_ctrl<="0110"; 
                when others=>
                    alu_ctrl<="0000";
            end case;
        when others=>
            alu_ctrl<="0000";
    end case;
end process;
end architecture;