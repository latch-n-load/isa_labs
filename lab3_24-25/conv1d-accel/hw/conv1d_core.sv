module conv1d_core #(
  parameter int unsigned IN_WD = 32'd8,
  parameter int unsigned KERNEL_SZ = 32'd5,
  parameter int unsigned TILE_SZ = 32'd8,
  parameter int unsigned NUM_WORDS = 32'd128,  // Number of Words in data array
  parameter int unsigned DATA_WIDTH = 32'd32,  // Data signal width
  localparam int unsigned AddrWidth = (NUM_WORDS > 32'd1) ? unsigned'($clog2(NUM_WORDS)) : 32'd1
) (
  input logic clk,
  input logic rst_n,

  // Config-status registers interface
  input  logic [DATA_WIDTH-1:0] config_reg_i,
  output logic [DATA_WIDTH-1:0] status_reg_o,

  // Memory interface
  output logic [ AddrWidth-1:0] core_sram_addr_o,
  input  logic [DATA_WIDTH-1:0] core_sram_data_in,  //Data input from accelerator memory
  output logic                  core_sram_req_o,
  output logic                  core_sram_we_o,
  output logic [           3:0] core_sram_be_o,
  output logic [DATA_WIDTH-1:0] core_sram_wdata_o
);

  // Multipliers in and out
  logic [IN_WD-1:0] MULT1_IN1, MULT1_IN2;
  logic [IN_WD-1:0] MULT2_IN1, MULT2_IN2;
  logic [IN_WD-1:0] MULT3_IN1, MULT3_IN2;
  logic [IN_WD-1:0] MULT4_IN1, MULT4_IN2;
  logic [2*IN_WD-1:0] PROD1, PROD2, PROD3, PROD4;
  logic [DATA_WIDTH-1:0] PROD_EXT1, PROD_EXT2, PROD_EXT3, PROD_EXT4;

  // Adder in and out
  logic [DATA_WIDTH-1:0] ADD_ACC_IN1, ADD_ACC_IN2;
  logic [DATA_WIDTH-1:0] ADD_ADDR_IN1, ADD_ADDR_IN2;
  logic [DATA_WIDTH-1:0] ADD1_OUT, ADD2_OUT, ADD3_OUT, ADD_ACC_OUT;
  logic [AddrWidth-1:0] ADD_ADDR_OUT;

  // Control signals
  logic sel_mux_mult4_in1, sel_mux_mult4_in2;
  logic lat_reg_acc, lat_reg_out_data;
  logic sel_mux_add_acc, sel_mux_f_a_offset;
  logic lat_prod_1, lat_prod_2, lat_prod_3, lat_prod_4;
  logic [1:0] sel_mux_add_addr_in1;
  logic clr_reg_acc;
  logic lat_in_smpl_addr, lat_kernel_addr, lat_out_smpl_addr;
  logic lat_nxt_kernel_addr, lat_nxt_in_smpl_addr, lat_nxt_out_smpl_addr;
  logic start_f_a, start_up, stop_o;


  // Counters signals
  logic en_count_in_smpl_offset, en_count_in_chnl, en_count_kernel_offset;
  logic [2:0] val_count_in_smpl_offset, val_count_kernel_offset;
  logic [7:0] val_count_in_chnl;
  logic [2:0] f_a_offset;
  // logic en_count_in_smpl, init_count_in_smpl, last_in_smpl;
  // logic [8:0] step_count_in_smpl, init_val_count_in_smpl, val_count_in_smpl;
  // logic en_count_wt, init_count_wt, last_wt;
  // logic [8:0] step_count_wt, init_val_count_wt, val_count_wt;
  // logic en_count_in_chnl, init_count_in_chnl, last_count_in_chnl;
  // logic [8:0] step_count_in_chnl, init_val_count_in_chnl, val_count_in_chnl;

  // Intermediate signals
  logic [DATA_WIDTH-1:0] wt_word1, in_smpl_word1, wt_word2, in_smpl_word2;
  logic [DATA_WIDTH-1:0] reg_prod_1_q, reg_prod_2_q, reg_prod_3_q, reg_prod_4_q;  // Registers for Products
  logic [AddrWidth-1:0] kernel_addr;
  reg   [AddrWidth-1:0] in_smpl_addr;  //todo reg perche
  logic [AddrWidth-1:0] out_smpl_addr;
  logic [AddrWidth-1:0] nxt_in_smpl_addr, nxt_kernel_addr, nxt_out_smpl_addr;

  // Signals for config and status registers
  logic                 start_i;
  logic [          4:0] IN_TILE_SIZE;
  logic [          4:0] INPUT_CH;
  logic [          3:0] KERNEL_LEN;
  logic                 in_progress;
  logic [AddrWidth-1:0] kernel_start_addr;
  logic [AddrWidth-1:0] out_smpl_start_addr;
  // logic unsigned [4:0] CHANNELS_DONE;
  logic                 tile_done, all_done;

  assign start_i               = config_reg_i[0];
  assign IN_TILE_SIZE        = config_reg_i[5:1];
  assign INPUT_CH            = config_reg_i[10:6];
  assign KERNEL_LEN          = config_reg_i[14:11];
  assign kernel_start_addr   = config_reg_i[21:15];
  assign out_smpl_start_addr = config_reg_i[28:22];
  assign status_reg_o[0]     = in_progress;
  // assign status_reg_o[10:6] = CHANNELS_DONE;
  assign status_reg_o[1]     = tile_done;
  assign status_reg_o[2]     = all_done;

  /////////////////////////////////
  // Datapath
  /////////////////////////////////

  // instantiate ff for latching start_i
  srff  u_srff_run (
    .clk_i (clk),
    .set_i (start_i),
    .reset_i (stop_o),
    .q (run)
  );

  // Instantiate Fetch and Align Unit
  fetch_align #(AddrWidth) u_f_a_smpl_wt (
    .clk            (clk),
    .rst_n          (rst_n),
    .start          (start_f_a),
    .data_in        (core_sram_data_in),
    .addr_in        (core_sram_addr_o),
    .offset         (f_a_offset),
    .smpl_wt_bound  (kernel_start_addr),
    .in_smpl_word1_o(in_smpl_word1),
    .in_smpl_word2_o(in_smpl_word2),
    .wt_word1_o     (wt_word1),
    .wt_word2_o     (wt_word2)
  );

  // MUXes to select bw 1st and 5th in_smple and wts
  mux2 #(IN_WD) u_mux_mult4_in1 (
    .out  (MULT4_IN1),
    .in0  (in_smpl_word1[31:24]),
    .in1  (in_smpl_word2[31:24]),
    .sel_i(sel_mux_mult4_in1)
  );
  mux2 #(IN_WD) u_mux_mult4_in2 (
    .out  (MULT4_IN2),
    .in0  (wt_word1[31:24]),
    .in1  (wt_word2[31:24]),
    .sel_i(sel_mux_mult4_in2)
  );

  assign MULT1_IN1 = in_smpl_word1[7:0];
  assign MULT1_IN2 = wt_word1[7:0];

  assign MULT2_IN1 = in_smpl_word1[15:8];
  assign MULT2_IN2 = wt_word1[15:8];

  assign MULT3_IN1 = in_smpl_word1[23:16];
  assign MULT3_IN2 = wt_word1[23:16];


  // Instantiate Multipliers
  multiplier #(IN_WD) u_mult1 (
    MULT1_IN1,
    MULT1_IN2,
    PROD1
  );
  multiplier #(IN_WD) u_mult2 (
    MULT2_IN1,
    MULT2_IN2,
    PROD2
  );
  multiplier #(IN_WD) u_mult3 (
    MULT3_IN1,
    MULT3_IN2,
    PROD3
  );
  multiplier #(IN_WD) u_mult4 (
    MULT4_IN1,
    MULT4_IN2,
    PROD4
  );
  assign PROD_EXT1 = PROD1[2*IN_WD-1] ? {16'hffff, PROD1} : {16'h0, PROD1};
  assign PROD_EXT2 = PROD2[2*IN_WD-1] ? {16'hffff, PROD2} : {16'h0, PROD2};
  assign PROD_EXT3 = PROD3[2*IN_WD-1] ? {16'hffff, PROD3} : {16'h0, PROD3};
  assign PROD_EXT4 = PROD4[2*IN_WD-1] ? {16'hffff, PROD4} : {16'h0, PROD4};

  // Registers for Products
  register #(DATA_WIDTH) u_reg_prod1 (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_prod_1),
    .d    (PROD_EXT1),
    .q    (reg_prod_1_q)
  );
  register #(DATA_WIDTH) u_reg_prod2 (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_prod_2),
    .d    (PROD_EXT2),
    .q    (reg_prod_2_q)
  );
  register #(DATA_WIDTH) u_reg_prod3 (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_prod_3),
    .d    (PROD_EXT3),
    .q    (reg_prod_3_q)
  );
  register #(DATA_WIDTH) u_reg_prod4 (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_prod_4),
    .d    (PROD_EXT4),
    .q    (reg_prod_4_q)
  );

  // Instantiate Adders
  adder #(DATA_WIDTH) u_add1 (
    reg_prod_1_q,
    reg_prod_2_q,
    ADD1_OUT
  );
  adder #(DATA_WIDTH) u_add2 (
    reg_prod_3_q,
    reg_prod_4_q,
    ADD2_OUT
  );
  adder #(DATA_WIDTH) u_add3 (
    ADD1_OUT,
    ADD2_OUT,
    ADD3_OUT
  );

  // MUX for u_add_acc ADD_ACC_IN1
  mux2 #(DATA_WIDTH) u_mux_add_acc (
    .out  (ADD_ACC_IN1),
    .in0  (ADD3_OUT),
    .in1  (reg_prod_4_q),
    .sel_i(sel_mux_add_acc)
  );

  // Accumulation Adder
  adder #(DATA_WIDTH) u_add_acc (
    ADD_ACC_IN1,
    ADD_ACC_IN2,
    ADD_ACC_OUT
  );

  // Accumulator Register
  register #(DATA_WIDTH) u_reg_acc (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_reg_acc),
    .clr (clr_reg_acc),
    .d    (ADD_ACC_OUT),
    .q    (ADD_ACC_IN2)
  );

  // Register for Output Samples
  register #(DATA_WIDTH) u_reg_out_data (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_reg_out_data),
    .d    (ADD_ACC_IN2),
    .q    (core_sram_wdata_o)
  );

  //////////////////////////////
  // Address Calculation Logic
  /////////////////////////////

  // Adder for Address Calculation
  adder #(AddrWidth) u_add_addr (
    ADD_ADDR_IN1,
    ADD_ADDR_IN2,
    ADD_ADDR_OUT
  );

  // Registers for in_smpl Addr
  register #(AddrWidth) u_reg_in_smpl_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_in_smpl_addr),
    .d    (nxt_in_smpl_addr),
    .q    (in_smpl_addr)
  );
  register #(AddrWidth) u_reg_nxt_in_smpl_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_nxt_in_smpl_addr),
    .d    (ADD_ADDR_OUT),
    .q    (nxt_in_smpl_addr)
  );

  // Registers for kernel_addr
  register #(AddrWidth) u_reg_kernel_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_kernel_addr),
    .d    (nxt_kernel_addr),
    .q    (kernel_addr)
  );
  register #(AddrWidth) u_reg_nxt_kernel_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_nxt_kernel_addr),
    .d    (ADD_ADDR_OUT),
    .q    (nxt_kernel_addr)
  );

  // Registers for out_smpl_addr
  register #(AddrWidth) u_reg_out_smpl_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_out_smpl_addr),
    .d    (nxt_out_smpl_addr),
    .q    (out_smpl_addr)
  );
  register #(AddrWidth) u_reg_nxt_out_smpl_addr (
    .clk  (clk),
    .rst_n(rst_n),
    .en   (lat_nxt_out_smpl_addr),
    .d    (ADD_ADDR_OUT),
    .q    (nxt_out_smpl_addr)
  );

  // MUX to select bw in_smpl and kernel offsets
  mux2 #(3) u_mux_f_a_offset (
    .out  (f_a_offset),
    .in0  ('d0), // todo in_smpl_offset to 0 for test_2_mem_mod
    .in1  (val_count_kernel_offset),   //todo kernel offset
    .sel_i(sel_mux_f_a_offset)
  );

  // MUXes for u_add_addr inputs
  mux4 #(AddrWidth) u_mux_add_addr_in1 (
    .out  (ADD_ADDR_IN1),
    .in0  (in_smpl_addr),
    .in1  (kernel_addr),
    .in2  (out_smpl_addr),
    .in3  ('h0),                  // todo in smple channel addressing.
    .sel_i(sel_mux_add_addr_in1)
  );

  // Instantiate Counters for offsets
  // counter #(3) u_count_in_smpl_offset (
  //   .clk_i       (clk),
  //   .rst_ni      (rst_n),
  //   .en_i        (en_count_in_smpl_offset),
  //   // .init_count_i(),
  //   // .init_val_i  (),
  //   .step_sz_i   ('h1),
  //   .limit_i     ('h3),
  //   .cur_count_o (val_count_in_smpl_offset),
  //   // .term_count_o()
  // );
  counter #(5) u_count_in_chnl (
    .clk_i      (clk),
    .rst_ni     (rst_n),
    .en_i       (en_count_in_chnl),
    // .init_count_i();
    // input logic [WD-1:0] init_val_i,
    .step_sz_i  ('h1),
    .limit_i    (INPUT_CH),
    .cur_count_o(val_count_in_chnl)
    // .term_count_o ()
  );
  counter #(3) u_count_kernel_offset (
    .clk_i      (clk),
    .rst_ni     (rst_n),
    .en_i       (en_count_kernel_offset),
    // .init_count_i();
    // input logic [WD-1:0] init_val_i,
    .step_sz_i  ('h1),
    .limit_i    ('h3),
    .cur_count_o(val_count_kernel_offset)
    // .term_count_o ()
  );

  ////////////////////////////
  // Control Unit
  ////////////////////////////
  typedef enum {
    IDLE,
    STATE_0,
    STATE_1,
    STATE_2,
    STATE_3,
    STATE_4,
    STATE_5
  } state;

  state CURRENT_STATE, NEXT_STATE;

  always_ff @(posedge clk or negedge rst_n or posedge start_i) begin
    if (!rst_n) begin
      CURRENT_STATE <= IDLE;
    end 
    else if (run) begin
      CURRENT_STATE <= NEXT_STATE;
    end
    else if (start_i) begin
      in_smpl_addr  <= 'd0;  // hardwire in_smpl_addr = 0 todo later
      kernel_addr   <= kernel_start_addr;
      out_smpl_addr <= out_smpl_start_addr;
    end
  end

  always_comb begin
    case (CURRENT_STATE)
      IDLE: begin
        core_sram_addr_o = 'd0;
        core_sram_req_o = 1'b0;
        core_sram_we_o = 1'b0;
        core_sram_be_o = 4'b0000;

        lat_nxt_in_smpl_addr = 1'b0;
        lat_nxt_kernel_addr = 1'b0;
        lat_nxt_out_smpl_addr = 1'b0;

        lat_in_smpl_addr = 1'b0;
        lat_kernel_addr = 1'b0;
        lat_out_smpl_addr = 1'b0;

        en_count_in_chnl = 1'b0;
        en_count_kernel_offset = 1'b0;

        lat_prod_1 = 1'b0;
        lat_prod_2 = 1'b0;
        lat_prod_3 = 1'b0;
        lat_prod_4 = 1'b0;

        lat_reg_acc = 1'b0;

        sel_mux_add_acc = 1'b0;

        status_reg_o = 32'h0;

        stop_o = 1'b0;
        clr_reg_acc = 1'b0;

        if (start_i) begin
          NEXT_STATE = STATE_1;
          start_up = 1'b1;
        end else begin
          NEXT_STATE = IDLE;
        end
      end
        // STATE_0: begin
        // // Update Addresses
        // sel_mux_add_addr_in1 = 2'b01;  // Select current kernel_addr
        // ADD_ADDR_IN2         = 'd1;  // Add 1 for next_kernel_addr
        // lat_nxt_kernel_addr  = 1'b1;  // Save it as next_kernel_addr

        // start_up = 1'b1;
        // in_progress             = 1'b1;
        // NEXT_STATE = STATE_1;
        // end
      STATE_1: begin  // fetch in_smpl_word1 and increment in_smpl_addr by 1
        // F_A with current Address and Offset
        start_f_a = 1'b1;
        core_sram_addr_o        = in_smpl_addr;
        sel_mux_f_a_offset      = 'b0;  // Select in_smpl_addr offset
        core_sram_req_o         = 1'b1;
        core_sram_we_o          = 1'b0;
        core_sram_be_o          = 4'b1111;

        // Update Addresses
        sel_mux_add_addr_in1    = 2'b00;  // Select current in_smpl_addr
        ADD_ADDR_IN2            = 'd1;  // Add 1 to current in_smpl_addr
        lat_nxt_in_smpl_addr    = 1'b1;  // Save it as next_in_smpl_addr
        lat_nxt_kernel_addr     = 1'b0;
        lat_nxt_out_smpl_addr   = 1'b0;

        // Save prev. updated next_addrs as current addr
        if (!start_up) begin        
          lat_in_smpl_addr      = 1'b0;  
          lat_kernel_addr       = 1'b1; // Save next_kernel_addr as current kernel_addr
        end

        // Disable counts (in case coming from some enabled state)
        // en_count_in_smpl_offset = 1'b0;
        en_count_in_chnl      = 1'b0;
        en_count_kernel_offset  = 1'b0;

        // Select in_smpl_word1 and wt_word1 for multi
        sel_mux_mult4_in1 = 1'b0;  // Select in_smpl_word1
        sel_mux_mult4_in2 = 1'b0;  // Select wt_word1
        // Latch Products (Coming from state_4) // (todo IF NEEDED) add more states and move mult there 
        lat_prod_1        = 1'b1;
        lat_prod_2        = 1'b1;
        lat_prod_3        = 1'b1;
        lat_prod_4        = 1'b1;

        in_progress             = 1'b1;
        NEXT_STATE              = STATE_2;
      end

      STATE_2: begin  // Fetch kernel word 1 and increment kernel addr by 1
        // F_A with current Address and Offset
        core_sram_addr_o      = kernel_addr;  // Apply addr for kernel
        sel_mux_f_a_offset    = 'b1;  // Select kernel_addr offset
        core_sram_req_o       = 1'b1;
        core_sram_we_o        = 1'b0;
        core_sram_be_o        = 4'b1111;
        // Update Addresses
        sel_mux_add_addr_in1  = 2'b01;  // Select current kernel_addr
        ADD_ADDR_IN2          = 'd1;  // Add 1 to current kernel_addr
        lat_nxt_in_smpl_addr  = 1'b0;
        lat_nxt_kernel_addr   = 1'b1;  // Save it as next_kernel_addr
        lat_nxt_out_smpl_addr = 1'b0;

        // Save prev. updated next_addrs as current addr
        lat_in_smpl_addr      = 1'b1;  // Save next_in_smpl_addr as current in_smpl_addr
        lat_kernel_addr       = 1'b0;

        // Select in_smpl_word2 and wt_word2 for multi
        sel_mux_mult4_in1 = 1'b1;  // Select in_smpl_word2
        sel_mux_mult4_in2 = 1'b1;  // Select wt_word2
                
        lat_prod_1        = 1'b1;
        lat_prod_2        = 1'b1;
        lat_prod_3        = 1'b1;
        lat_prod_4        = 1'b1;
        
        // Select in_smpl_word1 * wt_word1 for acc.
        sel_mux_add_acc = 1'b0;

        if (!start_up) begin
          lat_reg_acc = 1'b1;
        end
        
        in_progress           = 1'b1;
        NEXT_STATE            = STATE_3;
      end

      STATE_3: begin  // Fetch in_smpl word 2 and move to next pos (depending on offset)
        // F_A with current Address and Offset
        core_sram_addr_o        = in_smpl_addr;
        sel_mux_f_a_offset      = 'b0;  // Select in_smpl_addr offset
        core_sram_req_o         = 1'b1;
        core_sram_we_o          = 1'b0;
        core_sram_be_o          = 4'b1111;
        //Increment and check if INPUT_CH meets threshold for in_smpl addr = 0 (new data)
        // en_count_in_smpl_offset = 1'b1;
        en_count_in_chnl      = 1'b0;
        en_count_kernel_offset  = 1'b0;

        // Update Addresses
        if (val_count_in_chnl < INPUT_CH) begin
          sel_mux_add_addr_in1 = 2'b00;  // Select current in_smpl_addr
          ADD_ADDR_IN2         = 'd1;  // Add 1 for word 1 for in_smpl_addr of next_chanl
          lat_nxt_in_smpl_addr = 1'b1;  // Save it as next_in_smpl_addr
        end else begin // else Sub 32 back for in_smpl_addr = 0
          sel_mux_add_addr_in1 = 2'b00;  // Select current in_smpl_addr
          ADD_ADDR_IN2         = {{DATA_WIDTH - {7'b1}},{7'b1100001}};  // Sub 31 back to word 1 of in_smpl_addr @ 0
          lat_nxt_in_smpl_addr = 1'b1;  // Save it as next_in_smpl_addr
        end
        lat_nxt_kernel_addr     = 1'b0;
        lat_nxt_out_smpl_addr   = 1'b0;
        
        
        // Save prev. updated next_addrs as current addr
        lat_in_smpl_addr = 1'b0;
        lat_kernel_addr  = 1'b1;  // Save next_kernel_addr as current kernel_addr

        
        // Select in_smpl_word2 * wt_word2 for acc.
        sel_mux_add_acc = 1'b1;

        if (!start_up) begin
          lat_reg_acc = 1'b1;
        end

        in_progress      = 1'b1;
        NEXT_STATE       = STATE_4;
      end
      STATE_4: begin  // Fetch kernel word 2 and move to next pos (depending on offset)
        // F_A with current Address and Offset
        core_sram_addr_o        = kernel_addr;  // Apply addr for kernel
        sel_mux_f_a_offset      = 'b1;  // Select kernel_addr offset
        core_sram_req_o         = 1'b1;
        core_sram_we_o          = 1'b0;
        core_sram_be_o          = 4'b1111;
        
        // en_count_in_smpl_offset = 1'b0;
        en_count_in_chnl      = 1'b1;

        //Increment and check if offset meets threshold for next kernel addr
        if (val_count_in_chnl < INPUT_CH) begin
          en_count_kernel_offset = 1'b1;  // inc kernel offset i.e. new kernel = add++ , offet ++
          if (val_count_kernel_offset == 3) begin
            sel_mux_add_addr_in1 = 2'b01;  // Select current kernel_addr
            ADD_ADDR_IN2         = 'd1;  // Add 1 for word 1 for kernel_addr of next_chanl
            lat_nxt_kernel_addr  = 1'b1;  // Save it as next_kernel_addr
          end
        end else begin
          sel_mux_add_addr_in1 = 2'b01;  // Select current kernel_addr
          ADD_ADDR_IN2         = {{DATA_WIDTH - {7'b1}},{7'b1101101}};  // Sub 19 back to word 1 of kernel @ 0x40
          lat_nxt_kernel_addr  = 1'b1;  // Save it as next_kernel_addr
        end

        // Save prev. updated next_addrs as current addr
        lat_in_smpl_addr  = 1'b1;  // Save next_in_smpl_addr as current in_smpl_addr
        lat_kernel_addr   = 1'b0;
        lat_out_smpl_addr = 1'b0;

        // Select in_smpl_word1 * wt_word1 for acc.
        sel_mux_add_acc = 1'b0;
        lat_reg_acc = 1'b0; 

        start_up = 1'b0;
        if (val_count_in_chnl == INPUT_CH) begin
          lat_reg_out_data        = 1'b1; // Latch accumulator value as out_smpl
          NEXT_STATE        = STATE_5;
          clr_reg_acc = 1'b1;
        end else begin
          NEXT_STATE        = STATE_1;
        end
      end
      STATE_5: begin // Write to output
        // F_A with current Address and Offset
        start_f_a = 1'b0;
        core_sram_addr_o        = out_smpl_addr;  // Apply addr for out_smpl
        core_sram_req_o         = 1'b1;
        core_sram_we_o          = 1'b1; // write operation
        core_sram_be_o          = 4'b1111; // write 4 bytes

        en_count_in_chnl      = 1'b0;

        in_progress       = 1'b0;
        tile_done          = 1'b1;
        stop_o = 1'b1;

        NEXT_STATE = IDLE;

      end
      default: begin
        NEXT_STATE = IDLE;
      end
    endcase
  end
endmodule
