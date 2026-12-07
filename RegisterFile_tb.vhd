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