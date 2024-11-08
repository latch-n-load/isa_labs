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
    CLK     : in  std_logic;
    RST_n   : in  std_logic;

    VIN     : in  std_logic;
    VOUT    : out std_logic;

    DIN     : in  std_logic_vector(NBIT-1 downto 0);
    DOUT    : out std_logic_vector(NBIT-1 downto 0);

    B0      : out std_logic_vector(NBIT-1 downto 0);
    B1      : out std_logic_vector(NBIT-1 downto 0);
    B2      : out std_logic_vector(NBIT-1 downto 0);
    B3      : out std_logic_vector(NBIT-1 downto 0);
    B4      : out std_logic_vector(NBIT-1 downto 0);
    B5      : out std_logic_vector(NBIT-1 downto 0);
    B6      : out std_logic_vector(NBIT-1 downto 0);
    B7      : out std_logic_vector(NBIT-1 downto 0);
    B8      : out std_logic_vector(NBIT-1 downto 0));

end fir_filter;


ARCHITECTURE behavior OF fir_filter IS 

COMPONENT n_register IS
  GENERIC (NBIT: INTEGER := 13);  		
  PORT (
    D : IN STD_LOGIC_VECTOR (NBIT-1 DOWNTO 0);  
    CLK, RST_n, EN : IN STD_LOGIC;  
    Q : OUT STD_LOGIC_VECTOR (NBIT-1 DOWNTO 0)
  );  
END COMPONENT n_register;


SIGNAL xz: STD_LOGIC_VECTOR (0 TO 8) (NBIT-1 DOWNTO 0);
SIGNAL mult: STD_LOGIC_VECTOR (0 TO 8) (2*NBIT-1 DOWNTO 0);
SIGNAL sum: STD_LOGIC_VECTOR (0 TO 7) (NBIT-1 DOWNTO 0);
SIGNAL VIN;



 --- change the state names to match the state diagram
TYPE state IS (RESET, IDLE, DATA_CYCLE1, DATA_CYCLE2, LAST_DATA1);
SIGNAL present_state : state;
SIGNAL EN_REG_1, EN_REG_OUT, EN_SHIFT, RST_INT_n, EN_FIRST_REG: STD_LOGIC;

BEGIN 

    in_register: n_register
    GENERIC MAP (NBIT => NBIT)
    PORT MAP (D => DIN, CLK => CLK, RST_n => RST_INT_n, EN => EN_FIRST_REG, Q => xz(0));

    out_register: n_register
    GENERIC MAP (NBIT => NBIT)
    PORT MAP (D => sum(7), CLK => CLK, RST_n => RST_INT_n, EN => EN_REG_OUT, Q => DOUT);

    shift_register: FOR i IN 0 TO 7 GENERATE
        register_i: n_register
            GENERIC MAP (NBIT => NBIT)
            PORT MAP (D => xz(i), Q => xz(i+1), CLK => CLK, RST_n => RST_INT_n, EN => EN_SHIFT);
    END GENERATE shift_register;

    multipliers: FOR i IN 0 TO 8 GENERATE
        mult(i) <= signed(B(i)) * xz(i);
    END GENERATE multipliers;

    adders: FOR i IN 0 TO 7 GENERATE
        sum(i) <= mult(i)(NBIT-1 DOWNTO 0) + mult(i+1)(NBIT-1 DOWNTO 0);
    END GENERATE adders;
       
    state_process: PROCESS (CLK, RST_n, VIN)
    BEGIN 
        IF (RST_n = '0') THEN 
            present_state <= RESET; 
        ELSIF (rising_edge(CLK)) THEN
            CASE present_state IS
                WHEN RESET => present_state <= IDLE;
                WHEN IDLE => 
                    IF (VIN = '1') THEN 
                        present_state <= DATA_CYCLE1; 
                    ELSE 
                        present_state <= IDLE; 
                    END IF;
                WHEN DATA_CYCLE1 => 
                    IF (VIN = '0') THEN 
                        present_state <= LAST_DATA1; 
                    ELSE 
                        present_state <= DATA_CYCLE2;
                    END IF; 
                WHEN DATA_CYCLE2 => 
                    IF (VIN = '0') THEN 
                        present_state <= LAST_DATA1; 
                    ELSE 
                        present_state <= DATA_CYCLE2;
                    END IF; 
                WHEN LAST_DATA1 => present_state <= IDLE; 
            END CASE;
        END IF; 
    END PROCESS state_process; 

    output_process: PROCESS (present_state)
    BEGIN 
        VOUT <= '0';
        EN_REG_1 <= '0';
        EN_REG_OUT <= '0';
        EN_SHIFT <= '0';
        RST_INT_n <= '1';
        CASE present_state IS
            WHEN RESET => RST_INT_n <= '0';
            WHEN IDLE => EN_REG_1 <= '1';
            WHEN DATA_CYCLE1 => 
                EN_REG_OUT <= '1';
                EN_SHIFT <= '1';
            WHEN DATA_CYCLE2 => 
                EN_REG_OUT <= '1';
                EN_SHIFT <= '1';
                VOUT <= '1';
            WHEN LAST_DATA1 => VOUT <= '1';
        END CASE;
    END PROCESS output_process; 

    EN_FIRST_REG <= EN_REG_1 OR EN_SHIFT;



END ARCHITECTURE behavior;