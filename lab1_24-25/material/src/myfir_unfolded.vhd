    library ieee;
    use ieee.std_logic_1164.all;
    use ieee.numeric_std.all;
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

            DIN3k, DIN3k1, DIN3k2 : in std_logic_vector(NB-1 downto 0); -- 3 Parallel Inputs
            DOUT3k, DOUT3k1, DOUT3k2: out std_logic_vector(NB downto 0); -- 3 Parallel Outputs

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

        signal DOUT3k_SG, DOUT3k1_SG, DOUT3k2_SG : signed (NB downto 0);

        -- Signal Declarations for Input Registers and Shift Registers
        type SHIFT_DATA_ARRAY is array (0 to N) of signed (NB-1 downto 0);
        signal SHIFT_DATA1, SHIFT_DATA2, SHIFT_DATA3 : SHIFT_DATA_ARRAY;
        
        -- Signals for Product Storage
        type PROD_ARRAY is array (0 to 8) of signed(2*NB-1 downto 0);
        signal PROD1_SG, PROD2_SG, PROD3_SG : PROD_ARRAY;

        -- Signals for Products and Accumulations
    -- signal PROD1, PROD2, PROD3 : array (0 to N) of signed(2*NB-1 downto 0);

        type SHIFTED_PROD is array (0 to N) of signed (NB downto 0);        
        signal SHIFTED_PROD1, SHIFTED_PROD2, SHIFTED_PROD3 : SHIFTED_PROD;

        -- Pipeline Registers for storing shifted products
        signal PIPELINE_PROD1, PIPELINE_PROD2, PIPELINE_PROD3 : SHIFTED_PROD;

        -- Signals for Accumulation
        signal SUM1, SUM2, SUM3 : signed(NB+1-1 downto 0);

        -- FSM State Signals
        type STATE_TYPE is (RESET, IDLE, PROCESSING);
        signal CURRENT_STATE, NEXT_STATE : STATE_TYPE;

        -- Control Signals
        signal RST_n_SG, EN_IN_REG, EN_SHIFT, EN_PIPELINE_REG, EN_OUT_REG: std_logic;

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

    begin

        -- Input Registers using nb_register
        in_reg1: nb_register
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_IN_REG,
                D => signed(DIN3k),
                Q => SHIFT_DATA1(0)
            );

        in_reg2: nb_register
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_IN_REG,
                D => signed(DIN3k1),
                Q => SHIFT_DATA2(0)
            );

        in_reg3: nb_register
            port map (
                CLK => CLK,
                RST_n => RST_n_SG,
                EN => EN_IN_REG,
                D => signed(DIN3k2),
                Q => SHIFT_DATA3(0)
            );

        -- Shift Registers using nb_register
        shift_regs: for i in 0 to N-1 generate
            shift_reg1: nb_register
                port map (
                    CLK => CLK,
                    RST_n => RST_n_SG,
                    EN => EN_SHIFT_REG,
                    D => SHIFT_DATA1(i),
                    Q => SHIFT_DATA1(i+1)
                );

            shift_reg2: nb_register
                port map (
                    CLK => CLK,
                    RST_n => RST_n,
                    EN => EN_SHIFT_REG,
                    D => SHIFT_DATA2(i),
                    Q => SHIFT_DATA2(i+1)
                );

            shift_reg3: nb_register
                port map (
                    CLK => CLK,
                    RST_n => RST_n,
                    EN => EN_SHIFT_REG,
                    D => SHIFT_DATA3(i),
                    Q => SHIFT_DATA3(i+1)
                );
        end generate;

        -- MAC Operations for Parallel Inputs with Pipelining
        mac_pipeline: for i in 0 to N generate
            process(CLK, RST_n)
            begin
                if RST_n = '0' then
                    -- Reset all the shifted products to zero
                    SHIFTED_PROD1(i) <= (others => '0');
                    SHIFTED_PROD2(i) <= (others => '0');
                    SHIFTED_PROD3(i) <= (others => '0');
                elsif rising_edge(CLK) then
                    if EN_PIPELINE_REG = '1' then
                        -- Get Products for Data Stream 1
                        PROD1_SG(0) <= signed(B0) * SHIFT_DATA1(0);
                        PROD1_SG(1) <= signed(B1) * SHIFT_DATA1(1);
                        PROD1_SG(2) <= signed(B2) * SHIFT_DATA1(2);
                        PROD1_SG(3) <= signed(B3) * SHIFT_DATA1(3);
                        PROD1_SG(4) <= signed(B4) * SHIFT_DATA1(4);
                        PROD1_SG(5) <= signed(B5) * SHIFT_DATA1(5);
                        PROD1_SG(6) <= signed(B6) * SHIFT_DATA1(6);
                        PROD1_SG(7) <= signed(B7) * SHIFT_DATA1(7);
                        PROD1_SG(8) <= signed(B8) * SHIFT_DATA1(8);
        
                        -- Get Products for Data Stream 2
                        PROD2_SG(0) <= signed(B0) * SHIFT_DATA2(0);
                        PROD2_SG(1) <= signed(B1) * SHIFT_DATA2(1);
                        PROD2_SG(2) <= signed(B2) * SHIFT_DATA2(2);
                        PROD2_SG(3) <= signed(B3) * SHIFT_DATA2(3);
                        PROD2_SG(4) <= signed(B4) * SHIFT_DATA2(4);
                        PROD2_SG(5) <= signed(B5) * SHIFT_DATA2(5);
                        PROD2_SG(6) <= signed(B6) * SHIFT_DATA2(6);
                        PROD2_SG(7) <= signed(B7) * SHIFT_DATA2(7);
                        PROD2_SG(8) <= signed(B8) * SHIFT_DATA2(8);
        
                        -- Get Products for Data Stream 3
                        PROD3_SG(0) <= signed(B0) * SHIFT_DATA3(0);
                        PROD3_SG(1) <= signed(B1) * SHIFT_DATA3(1);
                        PROD3_SG(2) <= signed(B2) * SHIFT_DATA3(2);
                        PROD3_SG(3) <= signed(B3) * SHIFT_DATA3(3);
                        PROD3_SG(4) <= signed(B4) * SHIFT_DATA3(4);
                        PROD3_SG(5) <= signed(B5) * SHIFT_DATA3(5);
                        PROD3_SG(6) <= signed(B6) * SHIFT_DATA3(6);
                        PROD3_SG(7) <= signed(B7) * SHIFT_DATA3(7);
                        PROD3_SG(8) <= signed(B8) * SHIFT_DATA3(8);


                        -- Shift Products for Data Stream 1
                        --process(PROD1_SG)
                        --begin
                            for j in 0 to 8 loop
                                SHIFTED_PROD1(j)(NB downto SHAMT-NB+1) <= PROD1_SG(j)(2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16
                                SHIFTED_PROD1(j)(SHAMT-NB downto 0) <= (others => '0');                      -- bits 3...0 connected with 0
                            end loop;
                       -- end process;

                        -- Shift Products for Data Stream 2
                       -- process(PROD2_SG)
                        --begin
                            for j in 0 to 8 loop
                                SHIFTED_PROD2(j)(NB downto SHAMT-NB+1) <= PROD2_SG(j)(2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16
                                SHIFTED_PROD2(j)(SHAMT-NB downto 0) <= (others => '0');                      -- bits 3...0 connected with 0
                            end loop;
                        --end process;

                        -- Shift Products for Data Stream 3
                        --process(PROD3_SG)
                        --begin
                            for j in 0 to 8 loop
                                SHIFTED_PROD3(j)(NB downto SHAMT-NB+1) <= PROD3_SG(j)(2*NB-1 downto SHAMT); -- bits 14...4 connected with 25..16
                                SHIFTED_PROD3(j)(SHAMT-NB downto 0) <= (others => '0');                      -- bits 3...0 connected with 0
                            end loop;
                        --end process;

                    end if;
                end if;
            end process;
        end generate;
        

                -- Pipeline Registers for Data Stream 1
            gen_pipe_reg1: for j in 0 to 8 generate
                pipe_reg1: nb_register
                    generic map (NB => NB+1)
                    port map (
                        CLK => CLK,
                        RST_n => RST_n,
                        EN => EN_PIPELINE_REG,
                        D => SHIFTED_PROD1(j),
                        Q => PIPELINE_PROD1(j)
                    );
            end generate gen_pipe_reg1;

            -- Pipeline Registers for Data Stream 2
            gen_pipe_reg2: for j in 0 to 8 generate
                pipe_reg2: nb_register
                    generic map (NB => NB+1)
                    port map (
                        CLK => CLK,
                        RST_n => RST_n,
                        EN => EN_PIPELINE_REG,
                        D => SHIFTED_PROD2(j),
                        Q => PIPELINE_PROD2(j)
                    );
            end generate gen_pipe_reg2;

            -- Pipeline Registers for Data Stream 3
            gen_pipe_reg3: for j in 0 to 8 generate
                pipe_reg3: nb_register
                    generic map (NB => NB+1)
                    port map (
                        CLK => CLK,
                        RST_n => RST_n,
                        EN => EN_PIPELINE_REG,
                        D => SHIFTED_PROD3(j),
                        Q => PIPELINE_PROD3(j)
                    );
            end generate gen_pipe_reg3;

                
            -- Accumulation for Data Stream 1
            acc1: process(PIPELINE_PROD1)
            begin
                SUM1 <= (others => '0');
                for i in 0 to 8 loop
                    SUM1 <= SUM1 + PIPELINE_PROD1(i);
                end loop;
            end process;

            -- Accumulation for Data Stream 2
            acc2: process(PIPELINE_PROD2)
            begin
                SUM2 <= (others => '0');
                for i in 0 to 8 loop
                    SUM2 <= SUM2 + PIPELINE_PROD2(i);
                end loop;
            end process;

            -- Accumulation for Data Stream 3
            acc3: process(PIPELINE_PROD3)
            begin
                SUM3 <= (others => '0');
                for i in 0 to 8 loop
                    SUM3 <= SUM3 + PIPELINE_PROD3(i);
                end loop;
            end process;


        -- Output Registers using nb_register
        out_reg1: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n,
                EN => EN_OUT_REG,
                D => SUM1,
                Q => DOUT3k_SG
            );
        DOUT3k <= std_logic_vector(DOUT3k_SG);

        out_reg2: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n,
                EN => EN_OUT_REG,
                D => SUM2,
                Q => DOUT3k1_SG
            );
        DOUT3k1 <= std_logic_vector(DOUT3k1_SG);

        out_reg3: nb_register
            generic map (NB => NB+1)
            port map (
                CLK => CLK,
                RST_n => RST_n,
                EN => EN_OUT_REG,
                D => SUM3,
                Q => DOUT3k2_SG
            );
        DOUT3k2 <= std_logic_vector(DOUT3k2_SG);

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
    VOUT <= '0';
    EN_IN_REG <= '0';
    EN_SHIFT <= '0';
    EN_PIPELINE_REG <= '0';
    EN_OUT_REG <= '0';
    RST_n_SG <= '1';

    case CURRENT_STATE is
        when RESET => 
            RST_n_SG <= '0';  -- Assert reset signal during RESET state
            
        when IDLE => 
            EN_IN_REG <= '1';   -- Enable input registers for data capture
            EN_SHIFT <= '0';        -- Disable shift register in IDLE
            EN_PIPELINE_REG <= '0';  -- Disable pipeline registers
            EN_OUT_REG <= '0';  -- Disable output register
            VOUT <= '0';            -- Set VOUT to low in IDLE state
            
        when PROCESSING =>
            EN_IN_REG <= '1';       -- Enable input registers for 3 data streams
            EN_SHIFT <= '1';           -- Enable shift register to process 3 streams in parallel
            EN_PIPELINE_REG <= '1'; -- Enable pipeline registers to store shifted data
            EN_OUT_REG <= '1';      -- Enable output register to store results from all 3 streams
            VOUT <= '1';               -- Assert VOUT to indicate the data is ready for output
            
    end case;
end process;

    end arch_fir_filter_advanced;
