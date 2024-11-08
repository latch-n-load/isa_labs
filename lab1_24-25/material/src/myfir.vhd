library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_textio.all;

library std;
use std.textio.all;

entity fir_filter is
  generic (
    NBIT : integer := 13);
  port (
    CLK : in  std_logic;
    RST_n : in  std_logic; -- Active Low Reset

    VIN : in  std_logic;
    VOUT : out std_logic;

    DIN : in  std_logic_vector(NBIT-1 downto 0);
    DOUT : out std_logic_vector(NBIT-1 downto 0);

    B0 : in std_logic_vector(NBIT-1 downto 0);
    B1 : in std_logic_vector(NBIT-1 downto 0);
    B2 : in std_logic_vector(NBIT-1 downto 0);
    B3 : in std_logic_vector(NBIT-1 downto 0);
    B4 : in std_logic_vector(NBIT-1 downto 0);
    B5 : in std_logic_vector(NBIT-1 downto 0);
    B6 : in std_logic_vector(NBIT-1 downto 0);
    B7 : in std_logic_vector(NBIT-1 downto 0);
    B8 : in std_logic_vector(NBIT-1 downto 0));

end fir_filter;


architecture behavior of fir_filter is 

component nb_register is
  generic (NBIT: integer := 13);  		
  port (
    D : in std_logic_vector (NBIT-1 downto 0);  
    CLK, RST_n, EN : in std_logic;  
    Q : OUT std_logic_vector (NBIT-1 downto 0)
  );  
end component nb_register;


signal xz: std_logic_vector (0 to 8) (NBIT-1 downto 0);
signal mult: std_logic_vector (0 to 8) (2*NBIT-1 downto 0);
signal sum: std_logic_vector (0 to 7) (NBIT-1 downto 0);
signal VIN;

 --- change the state names to match the state diagram
type state is (RESET, IDLE, DATA_CYCLE1, DATA_CYCLE2, LAST_DATA1);
signal present_state : state;
signal EN_REG_1, EN_REG_OUT, EN_SHIFT, RST_INT_n, EN_FIRST_REG: std_logic;

begin 

    in_register: nb_register
    generic MAP (NBIT => NBIT)
    port MAP (D => DIN, CLK => CLK, RST_n => RST_INT_n, EN => EN_FIRST_REG, Q => xz(0));

    out_register: nb_register
    generic MAP (NBIT => NBIT)
    port MAP (D => sum(7), CLK => CLK, RST_n => RST_INT_n, EN => EN_REG_OUT, Q => DOUT);

    shift_register: for i in 0 to 7 generate
        register_i: nb_register
            generic MAP (NBIT => NBIT)
            port MAP (D => xz(i), Q => xz(i+1), CLK => CLK, RST_n => RST_INT_n, EN => EN_SHIFT);
    end generate shift_register;

    multipliers: for i in 0 to 8 generate
        mult(i) <= signed(B(i)) * xz(i);
    end generate multipliers;

    adders: for i in 0 to 7 generate
        sum(i) <= mult(i)(NBIT-1 downto 0) + mult(i+1)(NBIT-1 downto 0);
    end generate adders;
       
    state_process: process (CLK, RST_n, VIN)
    begin 
        if (RST_n = '0') then 
            present_state <= RESET; 
        elsif (rising_edge(CLK)) then
            case present_state is
                when RESET => present_state <= IDLE;
                when IDLE => 
                    if (VIN = '1') then 
                        present_state <= DATA_CYCLE1; 
                    else 
                        present_state <= IDLE; 
                    end if;
                when DATA_CYCLE1 => 
                    if (VIN = '0') then 
                        present_state <= LAST_DATA1; 
                    else 
                        present_state <= DATA_CYCLE2;
                    end if; 
                when DATA_CYCLE2 => 
                    if (VIN = '0') then 
                        present_state <= LAST_DATA1; 
                    else 
                        present_state <= DATA_CYCLE2;
                    end if; 
                when LAST_DATA1 => present_state <= IDLE; 
            end case;
        end if; 
    end process state_process; 

    output_process: process (present_state)
    begin 
        VOUT <= '0';
        EN_REG_1 <= '0';
        EN_REG_OUT <= '0';
        EN_SHIFT <= '0';
        RST_INT_n <= '1';
        case present_state is
            when RESET => RST_INT_n <= '0';
            when IDLE => EN_REG_1 <= '1';
            when DATA_CYCLE1 => 
                EN_REG_OUT <= '1';
                EN_SHIFT <= '1';
            when DATA_CYCLE2 => 
                EN_REG_OUT <= '1';
                EN_SHIFT <= '1';
                VOUT <= '1';
            when LAST_DATA1 => VOUT <= '1';
        end case;
    end process output_process; 

    EN_FIRST_REG <= EN_REG_1 or EN_SHIFT;

end architecture behavior;