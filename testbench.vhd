--3.2.1.1 ALU_tb.vhd
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_tb is
end ALU_tb;

architecture behavioral of ALU_tb is
component ALU is port( 
a,b :in std_logic_vector(7 downto 0);
c: in std_logic;
result: out std_logic_vector(7 downto 0)
);
end component;

signal a1,b1 :std_logic_vector(7 downto 0);
signal c1: std_logic;
signal result1: std_logic_vector(7 downto 0);

begin
M1: ALU port map(a=>a1,b=>b1,c=>c1,result=>result1);
process
begin

a1<="00000111";
b1<="11111101";
c1<= '0';
wait for 10 ns;

a1<="00000110";
b1<="11111010";
c1<='0';
wait for 10 ns;

a1<="00000101";
b1<="00001000";
c1<='1';
wait for 10 ns;

wait;
end process;
end architecture;
 
--3.2.1.2 Registerfile_tb.vhd  
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RegisterFile_tb is
end RegisterFile_tb;

architecture behavioral of RegisterFile_tb is
    component RegisterFile is port(
            clk:in std_logic;
            en:in std_logic;
            addr:in std_logic_vector(2 downto 0);
            data:in std_logic_vector(7 downto 0);
            addr1:in std_logic_vector(2 downto 0);
            addr2:in std_logic_vector(2 downto 0);
            data1:out std_logic_vector(7 downto 0);
            data2:out std_logic_vector(7 downto 0)
        );
    end component;

    signal clk:std_logic:='0';
    signal en:std_logic;
    signal addr:std_logic_vector(2 downto 0);
    signal data:std_logic_vector(7 downto 0);
    signal addr1:std_logic_vector(2 downto 0);
    signal addr2:std_logic_vector(2 downto 0);
    signal data1:std_logic_vector(7 downto 0);
    signal data2:std_logic_vector(7 downto 0);
begin
    UUT:RegisterFile port map(
        clk=>clk,
        en=>en,
        addr=>addr,
        data=>data,
        addr1=>addr1,
        addr2=>addr2,
        data1=>data1,
        data2=>data2
    );

process
    begin
        while now<100 ns loop
            clk<='0';
            wait for 5 ns;
            clk<='1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

process
    begin

        en<='1';
        addr<="100";
        data<="00000110";
        wait for 10 ns;

        addr<="101";
        data<="00001001";
        wait for 10 ns;

        addr<="110";
        data<="00000011";
        wait for 10 ns;

        en<='0';
        addr1<="100";
        addr2<="101";
        wait for 10 ns;

        wait;
    end process;
end Behavioral;

--3.2.1.3 Datamem_tb.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Datamem_tb is
end entity;

architecture sim of Datamem_tb is
signal clk:std_logic:='0';
signal we:std_logic;
signal addr:integer range 0 to 15;
signal din:std_logic_vector(31 downto 0);
signal dout:std_logic_vector(31 downto 0);

component Datamem
port(
    clk:in std_logic;
    we:in std_logic;
    addr:in integer range 0 to 15;
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Datamem port map(clk=>clk,we=>we,addr=>addr,din=>din,dout=>dout);

clk_process:process
begin
    clk<='0';wait for 5 ns;
    clk<='1';wait for 5 ns;
end process;

stimulus:process
begin
    we<='1';addr<=2;din<=std_logic_vector(to_unsigned(9,32));wait for 10 ns;
    addr<=3;din<=std_logic_vector(to_unsigned(4,32));wait for 10 ns;
    we<='0';addr<=2;wait for 10 ns;
    wait;
end process;
end architecture;


--3.2.1.4 Imem_tb.vhd 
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


--3.2.1.5 Control_tb.vhd  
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


--3.2.1.6 ALUcontrol_tb.vhd  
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


--3.2.1.7 PC_tb.vhd 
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


--3.2.1.8 s5Mux2to1_tb.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity s5Mux2to1_tb is
end entity;

architecture sim of s5Mux2to1_tb is
signal a,b,y:std_logic_vector(4 downto 0);
signal sel:std_logic;

component s5Mux2to1
port(
    a:in std_logic_vector(4 downto 0);
    b:in std_logic_vector(4 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(4 downto 0)
);
end component;

begin
uut:s5Mux2to1 port map(a=>a,b=>b,sel=>sel,y=>y);

stimulus:process
begin
    a<="11100";b<="01010";sel<='1';wait for 10 ns; 
    a<="11100";b<="01011";sel<='0';wait for 10 ns;
    wait;
end process;
end architecture;

--3.2.1.9 Signextension_tb.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Signextension_tb is
end entity;

architecture sim of Signextension_tb is
signal din:std_logic_vector(15 downto 0);
signal dout:std_logic_vector(31 downto 0);

component Signextension
port(
    din:in std_logic_vector(15 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Signextension port map(din=>din,dout=>dout);

stimulus:process
begin
    din<=x"FAAA";wait for 10 ns; 
    din<=x"AFFF";wait for 10 ns; 
    wait;
end process;
end architecture;

--3.2.1.10 s32mux2to1_tb.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity s32mux2to1_tb is
end entity;

architecture sim of s32mux2to1_tb is
signal a,b,y:std_logic_vector(31 downto 0);
signal sel:std_logic;

component s32mux2to1
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sel:in std_logic;
    y:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:s32mux2to1 port map(a=>a,b=>b,sel=>sel,y=>y);

stimulus:process
begin
    a<=x"CCCCCCCC";b<=x"BBBBBBBB";sel<='1';wait for 10 ns;
    sel<='0';wait for 10 ns; 
    wait;
end process;
end architecture;

--3.2.1.11 Leftshift_tb.vhd  
library ieee;
use ieee.std_logic_1164.all;

entity Leftshift_tb is
end entity;

architecture sim of Leftshift_tb is
signal din,dout:std_logic_vector(31 downto 0);

component Leftshift
port(
    din:in std_logic_vector(31 downto 0);
    dout:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Leftshift port map(din=>din,dout=>dout);

stimulus:process
begin
    din<=x"0FFFFFFF";wait for 10 ns;
    wait;
end process;
end architecture;

--3.2.1.12 Adder32_tb.vhd 
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Adder32_tb is
end entity;

architecture sim of Adder32_tb is
signal a,b,sum:std_logic_vector(31 downto 0);

component Adder32
port(
    a:in std_logic_vector(31 downto 0);
    b:in std_logic_vector(31 downto 0);
    sum:out std_logic_vector(31 downto 0)
);
end component;

begin
uut:Adder32 port map(a=>a,b=>b,sum=>sum);

stimulus:process
begin
    a<=x"CCCCCCCC";b<=x"BBBBBBBB";wait for 10 ns; 
    a<=x"BBBBBBBB";b<=x"55555556";wait for 10 ns; 
    wait;
end process;
end architecture;