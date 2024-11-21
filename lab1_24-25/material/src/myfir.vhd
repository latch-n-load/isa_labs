library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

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
        DOUT : out std_logic_vector(NB downto 0);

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
            D : in signed (NB-1 downto 0);
            Q: out signed (NB-1 downto 0));
    end component nb_register;

    -- Declare Signals
    signal DOUT_SG : signed (NB downto 0); -- Signed Output Samples

    type SHIFT_DATA_ARRAY is array (0 to N) of signed (NB-1 downto 0);
    signal SHIFT_DATA_SG : SHIFT_DATA_ARRAY;

    signal PROD0_SG, PROD1_SG, PROD2_SG, PROD3_SG, PROD4_SG, PROD5_SG, PROD6_SG, PROD7_SG, PROD8_SG : signed (2*NB-1 downto 0);
    signal PROD0_SHIFT_SG, PROD1_SHIFT_SG, PROD2_SHIFT_SG, PROD3_SHIFT_SG, PROD4_SHIFT_SG, PROD5_SHIFT_SG, PROD6_SHIFT_SG, PROD7_SHIFT_SG, PROD8_SHIFT_SG : signed (NB downto 0);
    signal SUM0_SG, SUM1_SG, SUM2_SG, SUM3_SG, SUM4_SG, SUM5_SG, SUM6_SG, SUM7_SG : signed (NB+1-1 downto 0);

    signal EN_OUT_REG_SG, EN_SHIFT_SG, RST_n_SG, EN_IN_REG_SG: std_logic;

    -- signal to hold VOUT
    signal VOUT_HOLD : std_logic := '0';

    -- FSM States
    type STATE_TYPE is (RESET, IDLE, PROCESSING);
    signal CURRENT_STATE, NEXT_STATE : STATE_TYPE;

begin 

    -- Instantiate input register
    -- Acquire from DIN and send to shift_register 0
    in_register: nb_register
    generic map (NB => NB)
    port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_IN_REG_SG, D => signed(DIN), Q => SHIFT_DATA_SG(0));

    -- Instantiate (N) shift registers.
    gEN_SHIFT_SG_registers: for i in 0 to N-1 generate
        shift_register: nb_register
            generic map (NB => NB)
            port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_SHIFT_SG, D => SHIFT_DATA_SG(i), Q => SHIFT_DATA_SG(i+1));
    end generate gEN_SHIFT_SG_registers;

    -- Instantiate output register
    -- Acquire data from final Adder and send to DOUT
    out_register: nb_register
    generic map (NB => NB+1) -- 
    port map (CLK => CLK, RST_n => RST_n_SG, EN => EN_OUT_REG_SG, D => SUM7_SG, Q => DOUT_SG);
    DOUT <= std_logic_vector(DOUT_SG);

    -- Get Products, * doesn't require operand resizing
    PROD0_SG <= signed (B0) * SHIFT_DATA_SG(0);
    PROD1_SG <= signed (B1) * SHIFT_DATA_SG(1);
    PROD2_SG <= signed (B2) * SHIFT_DATA_SG(2);
    PROD3_SG <= signed (B3) * SHIFT_DATA_SG(3);
    PROD4_SG <= signed (B4) * SHIFT_DATA_SG(4);
    PROD5_SG <= signed (B5) * SHIFT_DATA_SG(5);
    PROD6_SG <= signed (B6) * SHIFT_DATA_SG(6);
    PROD7_SG <= signed (B7) * SHIFT_DATA_SG(7);
    PROD8_SG <= signed (B8) * SHIFT_DATA_SG(8);

    -- Shift Products
    -- ((sx[i] * bi[i]) >> SHAMT) << (SHAMT - NB + 1); 
    -------------------- Shift 1, get 10b MSB from 26b keeping THD < -40dB _------------
    -------------------- Shift 2, amplification to match Matlab result ----------------
    PROD0_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD0_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD0_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD1_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD1_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD1_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD2_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD2_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD2_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD3_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD3_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD3_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD4_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD4_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD4_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD5_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD5_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD5_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD6_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD6_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD6_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD7_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD7_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD7_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
    PROD8_SHIFT_SG (NB downto SHAMT-NB+1) <= PROD8_SG (2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16  
    PROD8_SHIFT_SG (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 

    -- Get Sums, resize products to fit NB+1 bits
    SUM0_SG <= PROD0_SHIFT_SG + PROD1_SHIFT_SG;
    SUM1_SG <= SUM0_SG + PROD2_SHIFT_SG;
    SUM2_SG <= SUM1_SG + PROD3_SHIFT_SG;
    SUM3_SG <= SUM2_SG + PROD4_SHIFT_SG;
    SUM4_SG <= SUM3_SG + PROD5_SHIFT_SG;
    SUM5_SG <= SUM4_SG + PROD6_SHIFT_SG;
    SUM6_SG <= SUM5_SG + PROD7_SHIFT_SG;
    SUM7_SG <= SUM6_SG + PROD8_SHIFT_SG;

    -- Hold VOUT Logic
    VOUT_hold_PROC: process(CLK)
    begin
        if rising_edge(CLK) then 
            VOUT <= VOUT_HOLD;
        end if;
    end process;

    -- FSM State Transition Process
    transition_PROC: process(CLK, RST_n)
    begin
        if (RST_n = '0') then
            CURRENT_STATE <= RESET; -- Asynchronous RST active (low), CS = RESET                       
        elsif rising_edge(CLK) then
            CURRENT_STATE <= NEXT_STATE; -- When RST inactive CS = NS on every CLK rise edge
        end if;
    end process;

    -- FSM Next State Logic
    next_state_PROC: process(CURRENT_STATE, VIN)
    begin
        case CURRENT_STATE is
            when RESET =>
                if RST_n = '1' then
                    NEXT_STATE <= PROCESSING;                     -- Transition to IDLE after reset
                else
                    NEXT_STATE <= RESET;
                end if;
            when IDLE =>
                if VIN = '1' then
                    NEXT_STATE <= PROCESSING;               -- Move to processing when valid input is detected
                else
                    NEXT_STATE <= IDLE;
                end if;
            when PROCESSING =>
                if VIN = '1' then
                    NEXT_STATE <= PROCESSING;               -- Continue processing if VIN is still valid
                else
                    NEXT_STATE <= IDLE;                     -- Otherwise, return to IDLE
                end if;
        end case;
    end process;

    output_PROC : process(CURRENT_STATE)
    begin
        EN_IN_REG_SG <= '0';
        EN_OUT_REG_SG <= '0';
        EN_SHIFT_SG <= '0';
        RST_n_SG <= '1';
        case CURRENT_STATE is
            when RESET => 
                RST_n_SG <= '0';
                VOUT_HOLD <= '0';
            when IDLE => 
                EN_IN_REG_SG <= '1';
                EN_SHIFT_SG <= '0';
                EN_OUT_REG_SG <= '0';
                VOUT_HOLD <= '0';
            when PROCESSING => 
                EN_IN_REG_SG <= '1';
                EN_SHIFT_SG <= '1';
                EN_OUT_REG_SG <= '1';
                VOUT_HOLD <= '1';
        end case;
    end process;

end architecture arch_fir_filter;
