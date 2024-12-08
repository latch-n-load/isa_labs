library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;

use work.myTypes.all;

entity fir_filter_advanced is
    generic (
        NB : integer := 13;  -- Bit Width
        N : integer := 8;    -- Filter Order
        SHAMT : integer := 16  -- Shift Amount
    );
    port (
        CLK : in std_logic;
        RST_n : in std_logic; -- Active Low Reset
        VIN : in std_logic;   -- Valid Input Signal
        VOUT : out std_logic; -- Valid Output Signal
        DIN3k : in  std_logic_vector(NB-1 downto 0);
        DIN3k1 : in  std_logic_vector(NB-1 downto 0);
        DIN3k2 : in  std_logic_vector(NB-1 downto 0);

        DOUT3k : out  std_logic_vector(NB downto 0);
        DOUT3k1 : out  std_logic_vector(NB downto 0);
        DOUT3k2 : out std_logic_vector(NB downto 0);

        B0 : in std_logic_vector(NB-1 downto 0);
        B1 : in std_logic_vector(NB-1 downto 0);
        B2 : in std_logic_vector(NB-1 downto 0);
        B3 : in std_logic_vector(NB-1 downto 0);
        B4 : in std_logic_vector(NB-1 downto 0);
        B5 : in std_logic_vector(NB-1 downto 0);
        B6 : in std_logic_vector(NB-1 downto 0);
        B7 : in std_logic_vector(NB-1 downto 0);
        B8 : in std_logic_vector(NB-1 downto 0)
    );
end fir_filter_advanced;

architecture arch_fir_filter_advanced of fir_filter_advanced is

    -- Component Declaration for nb_register
    component nb_register is
        generic (
            NB: integer := 13);
        port (
            CLK : in std_logic;
            RST_n : in std_logic;
            EN : in std_logic;
            D : in signed (NB-1 downto 0);
            Q: out signed (NB-1 downto 0));
    end component;



    ------ Declare Signals
    signal DOUT3k_SG, DOUT3k1_SG, DOUT3k2_SG : signed (NB downto 0);   ----signed output samples

    -- Signal Declarations for Input Registers and Shift Registers
    type SHIFT_DATA_ARRAY1 is array (0 to 2) of signed (NB-1 downto 0);
    signal SHIFT_DATA_SG1 : SHIFT_DATA_ARRAY1;

    type SHIFT_DATA_ARRAY2 is array (0 to 3) of signed (NB-1 downto 0);
    signal SHIFT_DATA_SG2, SHIFT_DATA_SG3 : SHIFT_DATA_ARRAY2;
    
    -- Signals for Product Storage
    type PROD_ARRAY is array (0 to 8) of signed(2*NB-1 downto 0);
    signal PROD1_SG, PROD2_SG, PROD3_SG : PROD_ARRAY;

    type SHIFTED_PROD is array (0 to 8) of signed (NB downto 0);        
    signal PROD1_SHIFT_SG, PROD2_SHIFT_SG, PROD3_SHIFT_SG : SHIFTED_PROD;

    -- Pipeline Registers for storing shifted products
    signal PIPELINE_PROD1, PIPELINE_PROD2, PIPELINE_PROD3 : SHIFTED_PROD;

    -- Signals for Accumulation

    type SUM_SG is array (0 to 7) of signed (NB+1-1 downto 0);        
    signal SUM1_SG, SUM2_SG, SUM3_SG : SHIFTED_PROD;

  --  signal SUM1, SUM2, SUM3 : signed(NB+1-1 downto 0);

    -- FSM State Signals
    type STATE_TYPE is (RESET, IDLE, PROCESSING);
    signal CURRENT_STATE, NEXT_STATE : STATE_TYPE;

    -- Control Signals
    signal EN_OUT_REG_SG, EN_SHIFT_SG, RST_n_SG, EN_IN_REG_SG, EN_PIPELINE_REG : std_logic;

     -- signal to hold VOUT
     signal VOUT_HOLD : std_logic := '0';

 

begin

    --instantiate Input Registers using nb_register
    in_reg1: nb_register
		generic map (NB => NB)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_IN_REG_SG,
            D => signed(DIN3k),
            Q => SHIFT_DATA_SG1(0)
        );

    in_reg2: nb_register
		generic map (NB => NB)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_IN_REG_SG,
            D => signed(DIN3k1),
            Q => SHIFT_DATA_SG2(0)
        );

    in_reg3: nb_register
		generic map (NB => NB)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_IN_REG_SG,
            D => signed(DIN3k2),
            Q => SHIFT_DATA_SG3(0)
        );

    -- registers for xn[3k]
shift_reg_3k: for i in 0 to 1 generate	
	reg_i: nb_register generic map (NB => NB)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_SHIFT_SG,
            D => SHIFT_DATA_SG1(i),
            Q => SHIFT_DATA_SG1(i+1)
        );
end generate shift_reg_3k;

-- registers for xn[3k+1]
shift_reg_3k_plus_1: for i in 0 to 2 generate	
	reg_i: nb_register generic map (NB => NB)
                 port map (
                     CLK => CLK,
                     RST_n => RST_n_SG,
                     EN => EN_SHIFT_SG,
                     D => SHIFT_DATA_SG2(i),
                     Q => SHIFT_DATA_SG2(i+1)
                 );
end generate shift_reg_3k_plus_1;

-- registers for xn[3k+2]
shift_reg_3k_plus_2: for i in 0 to 2 generate	
	reg_i: nb_register generic map (NB => NB)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_SHIFT_SG,
            D => SHIFT_DATA_SG3(i),
            Q => SHIFT_DATA_SG3(i+1)
        );
end generate shift_reg_3k_plus_2;

        
    -- Instantiate Output Registers using nb_register
    out_reg1: nb_register
    generic map (NB => NB+1)
    port map (
        CLK => CLK,
        RST_n => RST_n_SG,
        EN => EN_OUT_REG_SG,
        D => SUM1_SG(7),
        Q => DOUT3k_SG
    );
    DOUT3k <= std_logic_vector(DOUT3k_SG);

    out_reg2: nb_register
        generic map (NB => NB+1)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_OUT_REG_SG,
            D => SUM2_SG(7),
            Q => DOUT3k1_SG
        );
    DOUT3k1 <= std_logic_vector(DOUT3k1_SG);

    out_reg3: nb_register
        generic map (NB => NB+1)
        port map (
            CLK => CLK,
            RST_n => RST_n_SG,
            EN => EN_OUT_REG_SG,
            D => SUM3_SG(7),
            Q => DOUT3k2_SG
        );
    DOUT3k2 <= std_logic_vector(DOUT3k2_SG);

 

                    -- Get Products for Data Stream 1
                    PROD1_SG(0) <= signed(B0) * SHIFT_DATA_SG1(0);
                    PROD1_SG(1) <= signed(B1) * SHIFT_DATA_SG3(1);
                    PROD1_SG(2) <= signed(B2) * SHIFT_DATA_SG2(1);
                    PROD1_SG(3) <= signed(B3) * SHIFT_DATA_SG1(1);
                    PROD1_SG(4) <= signed(B4) * SHIFT_DATA_SG3(2);
                    PROD1_SG(5) <= signed(B5) * SHIFT_DATA_SG2(2);
                    PROD1_SG(6) <= signed(B6) * SHIFT_DATA_SG1(2);
                    PROD1_SG(7) <= signed(B7) * SHIFT_DATA_SG3(3);
                    PROD1_SG(8) <= signed(B8) * SHIFT_DATA_SG2(3);
    
                    -- Get Products for Data Stream 2
                    PROD2_SG(0) <= signed(B0) * SHIFT_DATA_SG2(0);
                    PROD2_SG(1) <= signed(B1) * SHIFT_DATA_SG1(0);
                    PROD2_SG(2) <= signed(B2) * SHIFT_DATA_SG3(1);
                    PROD2_SG(3) <= signed(B3) * SHIFT_DATA_SG2(1);
                    PROD2_SG(4) <= signed(B4) * SHIFT_DATA_SG1(1);
                    PROD2_SG(5) <= signed(B5) * SHIFT_DATA_SG3(2);
                    PROD2_SG(6) <= signed(B6) * SHIFT_DATA_SG2(2);
                    PROD2_SG(7) <= signed(B7) * SHIFT_DATA_SG1(2);
                    PROD2_SG(8) <= signed(B8) * SHIFT_DATA_SG3(3);
    
                    -- Get Products for Data Stream 3
                    PROD3_SG(0) <= signed(B0) * SHIFT_DATA_SG3(0);
                    PROD3_SG(1) <= signed(B1) * SHIFT_DATA_SG2(0);
                    PROD3_SG(2) <= signed(B2) * SHIFT_DATA_SG1(0);
                    PROD3_SG(3) <= signed(B3) * SHIFT_DATA_SG3(1);
                    PROD3_SG(4) <= signed(B4) * SHIFT_DATA_SG2(1);
                    PROD3_SG(5) <= signed(B5) * SHIFT_DATA_SG1(1);
                    PROD3_SG(6) <= signed(B6) * SHIFT_DATA_SG3(2);
                    PROD3_SG(7) <= signed(B7) * SHIFT_DATA_SG2(2);
                    PROD3_SG(8) <= signed(B8) * SHIFT_DATA_SG1(2);


                    -- Shift Products for Data Stream 1
                    
                    PROD1_SHIFT_SG(0) (NB downto SHAMT-NB+1) <= PROD1_SG(0) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(0) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(1) (NB downto SHAMT-NB+1) <= PROD1_SG(1) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(1) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(2) (NB downto SHAMT-NB+1) <= PROD1_SG(2) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(2) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(3) (NB downto SHAMT-NB+1) <= PROD1_SG(3) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(3) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(4) (NB downto SHAMT-NB+1) <= PROD1_SG(4) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(4) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(5) (NB downto SHAMT-NB+1) <= PROD1_SG(5) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(5) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(6) (NB downto SHAMT-NB+1) <= PROD1_SG(6) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(6) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(7) (NB downto SHAMT-NB+1) <= PROD1_SG(7) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(7) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD1_SHIFT_SG(8) (NB downto SHAMT-NB+1) <= PROD1_SG(8) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD1_SHIFT_SG(8) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                

                    -- Shift Products for Data Stream 2
                   -- process(PROD2_SG)
                   PROD2_SHIFT_SG(0) (NB downto SHAMT-NB+1) <= PROD2_SG(0) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(0) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(1) (NB downto SHAMT-NB+1) <= PROD2_SG(1) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(1) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(2) (NB downto SHAMT-NB+1) <= PROD2_SG(2) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(2) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(3) (NB downto SHAMT-NB+1) <= PROD2_SG(3) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(3) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(4) (NB downto SHAMT-NB+1) <= PROD2_SG(4) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(4) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(5) (NB downto SHAMT-NB+1) <= PROD2_SG(5) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(5) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(6) (NB downto SHAMT-NB+1) <= PROD2_SG(6) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(6) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(7) (NB downto SHAMT-NB+1) <= PROD2_SG(7) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(7) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                   PROD2_SHIFT_SG(8) (NB downto SHAMT-NB+1) <= PROD2_SG(8) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                   PROD2_SHIFT_SG(8) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 

                    -- Shift Products for Data Stream 3
                    --process(PROD3_SG)
                    PROD3_SHIFT_SG(0) (NB downto SHAMT-NB+1) <= PROD3_SG(0) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(0) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(1) (NB downto SHAMT-NB+1) <= PROD3_SG(1) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(1) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(2) (NB downto SHAMT-NB+1) <= PROD3_SG(2) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(2) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(3) (NB downto SHAMT-NB+1) <= PROD3_SG(3) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(3) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(4) (NB downto SHAMT-NB+1) <= PROD3_SG(4) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(4) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(5) (NB downto SHAMT-NB+1) <= PROD3_SG(5) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(5) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(6) (NB downto SHAMT-NB+1) <= PROD3_SG(6) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(6) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(7) (NB downto SHAMT-NB+1) <= PROD3_SG(7) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(7) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 
                    PROD3_SHIFT_SG(8) (NB downto SHAMT-NB+1) <= PROD3_SG(8) (2*NB-1 downto SHAMT); -- bits 13...4 connected with 25..16  
                    PROD3_SHIFT_SG(8) (SHAMT-NB downto 0) <= (others => '0'); -- bits 3...0 connected with 0 


    -- registers at the output of multipliers 


    multipliers_out_regs1: for i in 0 to 8 generate
        reg_i: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_PIPELINE_REG,
                D => PROD1_SHIFT_SG(i),
                Q => PIPELINE_PROD1(i)
            );
    end generate multipliers_out_regs1;

    -- registers at the output of multipliers

    multipliers_out_regs2: for i in 0 to 8 generate
        reg_i: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_PIPELINE_REG,
                D => PROD2_SHIFT_SG(i),
                Q => PIPELINE_PROD2(i)
            );
    end generate multipliers_out_regs2;

    -- registers at the output of multipliers

    multipliers_out_regs3: for i in 0 to 8 generate
        reg_i: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_PIPELINE_REG,
                D => PROD3_SHIFT_SG(i),
                Q => PIPELINE_PROD3(i)
            );
    end generate multipliers_out_regs3;

 
 -- Accumulation for Data Stream 1
    SUM1_SG(0) <= PIPELINE_PROD1(0) + PIPELINE_PROD1(1);
    SUM1_SG(1) <= SUM1_SG(0) + PIPELINE_PROD1(2);
    SUM1_SG(2) <= SUM1_SG(1) + PIPELINE_PROD1(3);
    SUM1_SG(3) <= SUM1_SG(2) + PIPELINE_PROD1(4);
    SUM1_SG(4) <= SUM1_SG(3) + PIPELINE_PROD1(5);
    SUM1_SG(5) <= SUM1_SG(4) + PIPELINE_PROD1(6);
    SUM1_SG(6) <= SUM1_SG(5) + PIPELINE_PROD1(7);
    SUM1_SG(7) <= SUM1_SG(6) + PIPELINE_PROD1(8);

        -- Accumulation for Data Stream 2
        SUM2_SG(0) <= PIPELINE_PROD2(0) + PIPELINE_PROD2(1);
        SUM2_SG(1) <= SUM2_SG(0) + PIPELINE_PROD2(2);
        SUM2_SG(2) <= SUM2_SG(1) + PIPELINE_PROD2(3);
        SUM2_SG(3) <= SUM2_SG(2) + PIPELINE_PROD2(4);
        SUM2_SG(4) <= SUM2_SG(3) + PIPELINE_PROD2(5);
        SUM2_SG(5) <= SUM2_SG(4) + PIPELINE_PROD2(6);
        SUM2_SG(6) <= SUM2_SG(5) + PIPELINE_PROD2(7);
        SUM2_SG(7) <= SUM2_SG(6) + PIPELINE_PROD2(8);    

        -- Accumulation for Data Stream 3
    SUM3_SG(0) <= PIPELINE_PROD3(0) + PIPELINE_PROD3(1);
    SUM3_SG(1) <= SUM3_SG(0) + PIPELINE_PROD3(2);
    SUM3_SG(2) <= SUM3_SG(1) + PIPELINE_PROD3(3);
    SUM3_SG(3) <= SUM3_SG(2) + PIPELINE_PROD3(4);
    SUM3_SG(4) <= SUM3_SG(3) + PIPELINE_PROD3(5);
    SUM3_SG(5) <= SUM3_SG(4) + PIPELINE_PROD3(6);
    SUM3_SG(6) <= SUM3_SG(5) + PIPELINE_PROD3(7);
    SUM3_SG(7) <= SUM3_SG(6) + PIPELINE_PROD3(8);

 --Hold VOUT Logic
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
    CURRENT_STATE <= RESET;  -- Asynchronous reset (active low), state = RESET                       
elsif rising_edge(CLK) then
    CURRENT_STATE <= NEXT_STATE;  -- When RST inactive, next state is assigned on each rising edge of CLK
end if;
end process;

-- FSM Next State Logic
next_state_PROC: process(CURRENT_STATE, VIN)
begin
case CURRENT_STATE is
    when RESET =>
        if RST_n = '1' then
            NEXT_STATE <= IDLE;  -- Transition to IDLE after reset
        else
            NEXT_STATE <= RESET;  -- Stay in RESET until RST_n is high
        end if;
        
    when IDLE =>
        if VIN = '1' then
            NEXT_STATE <= PROCESSING;  -- Transition to PROCESSING when valid input is detected
        else
            NEXT_STATE <= IDLE;  -- Stay in IDLE if VIN is not valid
        end if;
        
    when PROCESSING =>
        if VIN = '1' then
            NEXT_STATE <= PROCESSING;  -- Continue processing if VIN is valid
        else
            NEXT_STATE <= IDLE;  -- If VIN is no longer valid, return to IDLE
        end if;
        
    end case;
end process;

-- FSM Output Logic (Control Signals)
output_PROC: process(CURRENT_STATE)
begin
-- Default values for all output signals

    EN_IN_REG_SG <= '0';
    EN_SHIFT_SG <= '0';
    EN_PIPELINE_REG <= '0';
    EN_OUT_REG_SG <= '0';
    RST_n_SG <= '1';

    case CURRENT_STATE is
        when RESET => 
            RST_n_SG <= '0';  -- Assert reset signal during RESET state
            VOUT_HOLD <= '0';  -- Hold VOUT low during RESET state
    
           
        when IDLE => 
            EN_IN_REG_SG <= '1';   -- Enable input registers for data capture
            EN_SHIFT_SG <= '0';        -- Disable shift register in IDLE
            EN_PIPELINE_REG <= '0';  -- Disable pipeline registers
            EN_OUT_REG_SG <= '0';  -- Disable output register
            VOUT_HOLD <= '0';            -- Set VOUT to low in IDLE state
           
            
        when PROCESSING =>
            EN_IN_REG_SG <= '1';       -- Enable input registers for 3 data streams
            EN_SHIFT_SG <= '1';           -- Enable shift register to process 3 streams in parallel
            EN_PIPELINE_REG <= '1'; -- Enable pipeline registers to store shifted data
            EN_OUT_REG_SG <= '1';      -- Enable output register to store results from all 3 streams
            VOUT_HOLD <= '1';               -- Assert VOUT to indicate the data is ready for output
          
            
            
    end case;
end process;

end arch_fir_filter_advanced;
