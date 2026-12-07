--3.2.1.1 ALU.vhd 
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

--3.2.1.2 Registerfile.vhd  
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

--3.2.1.3 Datamem.vhd 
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

--3.2.1.4 Imem.vhd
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
 
--3.2.1.5 Control.vhd  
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


--3.2.1.6 ALUcontrol.vhd 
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

--3.2.1.7 PC.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is
port(
    clk:in std_logic;
    we:in std_logic;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of PC is
signal reg:std_logic_vector(31 downto 0):=(others=>'0');
begin
process(clk)
begin
if rising_edge(clk) then
    if we='1' then
        reg<=din;
    end if;
end if;
end process;
dout<=reg;
end architecture;


--3.2.1.8 s5Mux2to1.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity s5Mux2to1 is
port(
    a:in std_logic_vector(4 downto 0);
    b:in std_logic_vector(4 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(4 downto 0)
);
end entity;

architecture behavioral of s5Mux2to1 is
begin
y<=b when sel='1' else a;
end architecture;

--3.2.1.9 Signextension.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Signextension is
port(
    din:in std_logic_vector(15 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Signextension is
begin
dout<=std_logic_vector(resize(signed(din),32));
end architecture;

--3.2.1.10 s32mux2to1.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity s32mux2to1 is
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of s32mux2to1 is
begin
y<=b when sel='1' else a;
end architecture;

--3.2.1.11 Leftshift.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity Leftshift is
port(
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Leftshift is
begin
dout<=din(29 downto 0)&"00";
end architecture;

--3.2.1.12 Adder32.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Adder32 is
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sum:out std_logic_vector(31 downto 0)
);
end entity;

architecture behavioral of Adder32 is
begin
sum<=std_logic_vector(unsigned(a)+unsigned(b));
end architecture;
