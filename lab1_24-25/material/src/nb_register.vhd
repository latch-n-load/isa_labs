library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity nb_register is
    generic (
        NB: integer := 13);
    port (
        CLK : in std_logic;
        RST_n : in std_logic;
        EN : in std_logic;
        D : in signed (NB-1 downto 0);
        Q: out signed (NB-1 downto 0));
end nb_register;

architecture arch_nb_register of nb_register is
begin
    process (CLK, RST_n)
    begin
        if rising_edge(CLK) then
            if (RST_n = '0') then
                Q <= (others => '0');
                elsif (EN = '1') then
                Q <= D;
            end if;
        end if;
    end process;
end arch_nb_register;



library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity nb_register2 is
    generic (
        NB: integer := 14);
    port (
        CLK : in std_logic;
        RST_n : in std_logic;
        EN : in std_logic;
        D : in signed (NB-1 downto 0);
        Q: out signed (NB-1 downto 0));
end nb_register2;

architecture arch_nb_register2 of nb_register2 is
begin
    process (CLK, RST_n)
    begin
        if rising_edge(CLK) then
            if (RST_n = '0') then
                Q <= (others => '0');
                elsif (EN = '1') then
                Q <= D;
            end if;
        end if;
    end process;
end arch_nb_register2;
