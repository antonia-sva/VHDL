library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RegisterFile is port(
        clk:in std_logic;
        en:in std_logic;
        addr:in std_logic_vector(2 downto 0);
        data:in std_logic_vector(7 downto 0);
        addr1:in std_logic_vector(2 downto 0);
        addr2:in std_logic_vector(2 downto 0);
        data1:out std_logic_vector(7 downto 0);
        data2:out std_logic_vector(7 downto 0)
    );
end RegisterFile;

architecture behavioral of RegisterFile is
    type reg_array is array(0 to 7) of std_logic_vector(7 downto 0);
    signal regs:reg_array:=(others=>(others=>'0'));
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if en='1' then
                regs(to_integer(unsigned(addr)))<=data;
            end if;
        end if;
    end process;

    data1<=regs(to_integer(unsigned(addr1)));
    data2<=regs(to_integer(unsigned(addr2)));
end architecture;