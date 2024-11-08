library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_textio.all;

library std;
use std.textio.all;

entity fir_filter is
    generic (
        NB : integer := 13; -- Bit Width
        N : integer := 8); -- Filter Order
    port (
        CLK : in  std_logic;
        RST_n : in  std_logic; -- Active Low Reset

        VIN : in  std_logic;
        VOUT : out std_logic;

        DIN : in  std_logic_vector(NB-1 downto 0);
        DOUT : out std_logic_vector(NB-1 downto 0); -- todo Check and set Bitwidth based on THD

        B0 : in std_logic_vector(NB-1 downto 0);
        B1 : in std_logic_vector(NB-1 downto 0);
        B2 : in std_logic_vector(NB-1 downto 0);
        B3 : in std_logic_vector(NB-1 downto 0);
        B4 : in std_logic_vector(NB-1 downto 0);
        B5 : in std_logic_vector(NB-1 downto 0);
        B6 : in std_logic_vector(NB-1 downto 0);
        B7 : in std_logic_vector(NB-1 downto 0);
        B8 : in std_logic_vector(NB-1 downto 0));
end fir_filter;

architecture arch_fir_filter of fir_filter is 

component nb_register is
    generic (
        NB: integer := 13);
    port (
        CLK : in std_logic;
        RST_n : in std_logic;
        EN : in std_logic;
        D : in std_logic_vector (NB-1 downto 0);
        Q: out std_logic_vector (NB-1 downto 0));
end component nb_register;

-- Declare Signals
signal SHIFT_DATA_SG: array (0 to N) of std_logic_vector (NB-1 downto 0); -- signal bw shift registers' Q -> D
signal mult: std_logic_vector (0 to N) (2*NB-1 downto 0);
signal sum: std_logic_vector (0 to N-1) (NB-1 downto 0);
signal VIN;

-- change the state names to match the state diagram
type state is (RESET, IDLE, DATA_CYCLE1, DATA_CYCLE2, LAST_DATA1);
signal present_state : state;
signal EN_REG_1, EN_OUT_REG_SG, EN_SHIFT, RST_n_SG, EN_IN_REG_SG: std_logic;

BEGIN 

    -- Instantiate input register
    -- Acquire from DIN and send to shift_register 0
    in_register: nb_register
    generic map (NB => NB)
    port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_IN_REG_SG, D => DIN, Q => SHIFT_DATA_SG(0));

    -- Instantiate (N) shift registers.
    gen_shift_registers: for i in 0 to N-1 generate
        shift_register: nb_register
            generic map (NB => NB)
            port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_SHIFT, D => SHIFT_DATA_SG(i), Q => SHIFT_DATA_SG(i+1));
    end generate gen_shift_registers;

    -- Instantiate output register
    -- Acquire data from final Adder and send to DOUT
    out_register: nb_register
    generic map (NB => NB)
    port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_OUT_REG_SG, D => sum(N-1), Q => DOUT);

    multipliers: for i in 0 to N-1 generate
        mult(i) <= signed(B(i)) * SHIFT_DATA_SG(i);
        -- Todo shifting and bit discard missing
    end generate multipliers;

    adders: for i in 0 to N-1 generate
        sum(i) <= mult(i)(NB-1 downto 0) + mult(i+1)(NB-1 downto 0);
    end generate adders;
       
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
        EN_OUT_REG_SG <= '0';
        EN_SHIFT <= '0';
        RST_n_SG <= '1';
        case present_state is
            when RESET => RST_n_SG <= '0';
            when IDLE => EN_REG_1 <= '1';
            when DATA_CYCLE1 => 
                EN_OUT_REG_SG <= '1';
                EN_SHIFT <= '1';
            when DATA_CYCLE2 => 
                EN_OUT_REG_SG <= '1';
                EN_SHIFT <= '1';
                VOUT <= '1';
            WHEN LAST_DATA1 => VOUT <= '1';
        END CASE;
    END PROCESS output_process; 

    EN_IN_REG_SG <= EN_REG_1 or EN_SHIFT;

end architecture arch_fir_filter;
