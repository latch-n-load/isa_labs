library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_textio.all;

-- library std;
-- use std.textio.all;
use work.myTypes.all;

entity fir_filter is
    generic (
        NB : integer := 13; -- Bit Width
        N : integer := 8; -- Filter Order
        SHAMT : integer := 16); -- Shift Amount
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
end component;

-- Declare Signals
type REG_DATA_ARRAY is array (0 to N) of std_logic_vector(NB-1 downto 0);
signal SHIFT_DATA_SG : REG_DATA_ARRAY;
-- signal SHIFT_DATA_SG : array (0 to N) of std_logic_vector (NB-1 downto 0);
-- signal SHIFT_DATA_SG: array (0 to N) of std_logic_vector (NB-1 downto 0); -- signal bw shift registers' Q -> D
signal PROD0_SG, PROD1_SG, PROD2_SG, PROD3_SG, PROD4_SG, PROD5_SG, PROD6_SG, PROD7_SG, PROD8_SG : std_logic_vector (2*NB-1 downto 0);
signal PROD0_SHIFT_SG, PROD1_SHIFT_SG, PROD2_SHIFT_SG, PROD3_SHIFT_SG, PROD4_SHIFT_SG, PROD5_SHIFT_SG, PROD6_SHIFT_SG, PROD7_SHIFT_SG, PROD8_SHIFT_SG : std_logic_vector (2*NB-SHAMT-1 downto 0);
signal SUM0_SG, SUM1_SG, SUM2_SG, SUM3_SG, SUM4_SG, SUM5_SG, SUM6_SG, SUM7_SG : std_logic_vector (NB+1-1 downto 0);
-- signal VIN;

-- change the state names to match the state diagram
type state is (RESET, IDLE, DATA_CYCLE1, DATA_CYCLE2, LAST_DATA1);
signal present_state : state;
signal EN_REG_1, EN_OUT_REG_SG, EN_SHIFT, RST_n_SG, EN_IN_REG_SG: std_logic;

BEGIN 

    -- Instantiate input register
    -- Acquires from DIN and send to shift_register 0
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
    -- Acquires data from final Adder and send to DOUT
    out_register: nb_register
    generic map (NB => NB)
    port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_OUT_REG_SG, D => SUM7_SG, Q => DOUT);

    -- Get Products
    PROD0_SG <= B0 * SHIFT_DATA_SG(0);
    PROD1_SG <= B1 * SHIFT_DATA_SG(1);
    PROD2_SG <= B2 * SHIFT_DATA_SG(2);
    PROD3_SG <= B3 * SHIFT_DATA_SG(3);
    PROD4_SG <= B4 * SHIFT_DATA_SG(4);
    PROD5_SG <= B5 * SHIFT_DATA_SG(5);
    PROD6_SG <= B6 * SHIFT_DATA_SG(6);
    PROD7_SG <= B7 * SHIFT_DATA_SG(7);
    PROD8_SG <= B8 * SHIFT_DATA_SG(8);

    -- Shift Products
    -- ((sx[i] * bi[i]) >> SHAMT) << (SHAMT - NB + 1);

    ----------- Solution 1: 2 Shifts, size of Y is difficult to determine parameterically) -------------------------
    -- PROD0_SHIFT_SG(NB downto SHMAT-NB+1) <= PROD0_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD0_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    ----------------------------------------------------------------------------------------------------------------

    ----------- Solution 2: 1 Shift, Adding 9 shifted values brings Y to right size --------------------------------
    PROD0_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD0_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    PROD1_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD1_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD1_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD2_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD2_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD2_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD3_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD3_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD3_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD4_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD4_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD4_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD5_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD5_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD5_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD6_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD6_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD6_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD7_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD7_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD7_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.
    PROD8_SHIFT_SG(2*NB-SHAMT-1 downto 0) <= PROD8_SG (2NB-1 downto SHAMT); -- bits 25 to 16 connected (BW = 10b)
    -- PROD8_SHIFT_SG(SHMAT-NB downto 0) <= (others => '0') -- left shift 0000 in 4LSB.

    -- Get Sums 
    SUM0_SG <= PROD0_SHIFT_SG + PROD1_SHIFT_SG;
    SUM1_SG <= PROD1_SHIFT_SG + PROD2_SHIFT_SG;
    SUM2_SG <= PROD2_SHIFT_SG + PROD3_SHIFT_SG;
    SUM3_SG <= PROD3_SHIFT_SG + PROD4_SHIFT_SG;
    SUM4_SG <= PROD4_SHIFT_SG + PROD5_SHIFT_SG;
    SUM5_SG <= PROD5_SHIFT_SG + PROD6_SHIFT_SG;
    SUM6_SG <= PROD6_SHIFT_SG + PROD7_SHIFT_SG;
    SUM7_SG <= PROD7_SHIFT_SG + PROD8_SHIFT_SG;

    -- adders: for i in 0 to N-1 generate
    --     sum(i) <= mult(i)(NB-1 downto 0) + mult(i+1)(NB-1 downto 0);
    -- end generate adders;
       
    state_process: PROCESS (CLK, RST_n, VIN)
    BEGIN 
        IF (RST_n = '0') THEN 
            present_state <= RESET; 
        ELSIF (rising_edge(CLK)) THEN
            CASE present_state IS
                WHEN RESET => present_state <= IDLE;
                WHEN IDLE => 
                    IF (VIN = '1') THEN -- A new sample is valid
                        present_state <= DATA_CYCLE1; 
                    ELSE 
                        present_state <= IDLE; -- present state = idle for VIN != 1
                    END IF;
                WHEN DATA_CYCLE1 => 
                    IF (VIN = '0') THEN 
                        present_state <= LAST_DATA1; 
                    ELSE 
                        present_state <= DATA_CYCLE2; -- When data cycle 1, set to data cycl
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
