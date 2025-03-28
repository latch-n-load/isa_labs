module conv1d_dapath (
    parameter int unsigned IN_WD = 32'd8,
    parameter int unsigned KERNEL_SZ = 32'd5
    parameter int unsigned TILE_SZ = 32'd8,
    parameter int unsigned NUM_WORDS = 32'd128,  // Number of Words in data array
    parameter int unsigned DATA_WIDTH = 32'd32,  // Data signal width
    localparam int unsigned AddrWidth = (NUM_WORDS > 32'd1) ? unsigned'($clog2(NUM_WORDS)) : 32'd1

) (
    input logic clk,
    input logic rst_n,

    // Config-status registers interface
    input logic [DATA_WIDTH:0] config_reg_i,
    output logic [DATA_WIDTH:0] status_reg_o,

    // Memory interface
    output logic [AddrWidth-1:0] addr_o,
    input logic [DATA_WIDTH-1:0] data_in, //Data input from accelerator memory
    output logic req_o,
    output logic we_o,
    output logic [3:0] be_o,
    output logic [DATA_WIDTH-1:0] wdata_o
);

    // Multipliers in and out
    wire [IN_WD-1:0] MULT1_IN1, MULT1_IN2;
    wire [IN_WD-1:0] MULT2_IN1, MULT2_IN2;
    wire [IN_WD-1:0] MULT3_IN1, MULT3_IN2;
    wire [IN_WD-1:0] MULT4_IN1, MULT4_IN2;
    wire [2*IN_WD-1:0] PROD1, PROD2, PROD3, PROD4;
    wire [DATA_WIDTH-1:0] PROD_EXT1, PROD_EXT1, PROD_EXT1, PROD_EXT1;

    // Adder in and out
    wire [DATA_WIDTH-1:0] ADD_ACC_IN1, ADD_ACC_IN2;
    wire [DATA_WIDTH-1:0] ADD_ADDR_IN1, ADD_ADDR_IN2;
    wire [DATA_WIDTH-1:0] ADD1_OUT, ADD2_OUT, ADD3_OUT, ADD_ACC_OUT, ADD_ADDR_OUT;

    // Control signals
    wire logic sel_mux_mult1_in1, sel_mux_mult1_in2;
    wire logic lat_reg_acc, lat_reg_out_data;
    wire logic sel_mux_add_acc, sel_mux_f_a_offset;
    wire logic lat_prod_1, lat_prod_2, lat_prod_3, lat_prod_4;
    wire logic [1:0] sel_mux_add_addr_in1, sel_mux_add_addr_in1;
    wire lat_nxt_kernel_addr, lat_nxt_in_smpl_addr, lat_nxt_out_smpl_addr;

    // Counters signals
    wire logic en_count_in_smpl_offset;
    wire logic [2:0] val_count_in_smpl_offset, val_count_kernel_offset;
    wire logic [7:0] val_count_chnl_tile;
    wire logic [2:0] f_a_offset;
    // wire logic en_count_in_smpl, init_count_in_smpl, last_in_smpl;
    // wire [8:0] step_count_in_smpl, init_val_count_in_smpl, val_count_in_smpl;
    // wire logic en_count_wt, init_count_wt, last_wt;
    // wire [8:0] step_count_wt, init_val_count_wt, val_count_wt;
    // wire logic en_count_in_chnl, init_count_in_chnl, last_count_in_chnl;
    // wire [8:0] step_count_in_chnl, init_val_count_in_chnl, val_count_in_chnl;

    // Intermediate signals
    wire [DATA_WIDTH-1:0] wt_word1, in_smpl_word1;
    wire [IN_WD-1:0] wt_word2, in_smpl_word2;
    wire [2*IN_WD-1:0] reg_prod_1_q, reg_prod_2_q, reg_prod_3_q, reg_prod_4_q; // Registers for Products
    wire [KERNEL_SZ*2*IN_WD-1:0] PRODS;
    wire [DATA_WIDTH-1:0] reg_acc_q;
    wire int unsigned [AddrWidth-1:0] kernel_addr ;
    reg int unsigned [AddrWidth-1:0] in_smpl_addr;
    wire int unsigned [AddrWidth-1:0] out_smpl_addr;

    // Signals for config and status registers
    wire logic START;
    wire int unsigned [4:0] IN_TILE_SIZE;
    wire int unsigned [4:0] IN_CHANNELS;
    wire int unsigned [3:0] KERNEL_SIZE;
    wire logic IN_PROGRESS;
    wire logic unsigned [4:0] CHANNELS_DONE;
    wire logic ALL_DONE

    assign START = config_reg_i [0];
    assign IN_TILE_SIZE = config_reg_i [5:1];
    assign IN_CHANNELS = config_reg_i [10:6];
    assign KERNEL_SIZE = config_reg_i [14:11];
    assign status_reg_o[0] = IN_PROGRESS;
    assign status_reg_o[10:6] = CHANNELS_DONE;
    assign status_reg_o[1]= ALL_DONE;

    /////////////////////////////////
    // Datapath
    /////////////////////////////////
        
    // Instantiate Fetch and Align Unit
    align u_align_smpl_wt (
        .clk (clk),
        .rst_n (rst_n),
        .data_in (data_in),
        .addr_in (addr_o),
        .offset (f_a_offset),
        .smpl_wt_bound (32'd64), //todo hardwire or calculate from config-status reg.
        .in_smpl_word1_o (in_smpl_word1),
        .in_smpl_word2_o (in_smpl_word2),
        .wt_word1_o (wt_word1),
        .wt_word2_o (wt_word2)
    );

    // MUXes to select bw 1st and 5th in_smple and wts
    mux2 #(IN_WD) u_mux_mult1_in1 (
        .out (MULT1_IN1),
        .in0 (in_smpl_word1[7:0]),
        .in1 (in_smpl_word2),
        .sel_i (sel_mux_mult1_in1)
    );
    mux2 #(IN_WD) u_mux_mult1_in2 (
        .out (MULT1_IN2),
        .in0 (wt_word1[7:0]),
        .in1 (wt_word2),
        .sel_i (sel_mux_mult1_in2)
    );

    assign MULT2_IN1 = in_smpl_word1 [15:8];
    assign MULT2_IN2 = wt_word1 [15:8];

    assign MULT3_IN1 = in_smpl_word1 [23:16];
    assign MULT3_IN2 = wt_word1 [23:16];

    assign MULT4_IN1 = in_smpl_word1 [31:24];
    assign MULT4_IN2 = wt_word1 [31:24];

    // Instantiate Multipliers
    mult #(IN_WD) u_mult1 (
        MULT1_IN1,
        MULT1_IN2,
        PROD1
    );
    mult #(IN_WD) u_mult2 (
        MULT2_IN1,
        MULT2_IN2,
        PROD2
    );
    mult #(IN_WD) u_mult3 (
        MULT3_IN1,
        MULT3_IN2,
        PROD3
    ); 
    mult #(IN_WD) u_mult4 (
        MULT4_IN1,
        MULT4_IN2,
        PROD4
    ); 
    assign PROD_EXT1 = PROD1[2*IN_WD-1] ? {16'hffff, PROD1} : {16'h0, PROD1};
    assign PROD_EXT2 = PROD2[2*IN_WD-1] ? {16'hffff, PROD2} : {16'h0, PROD2};
    assign PROD_EXT3 = PROD3[2*IN_WD-1] ? {16'hffff, PROD3} : {16'h0, PROD3};
    assign PROD_EXT4 = PROD4[2*IN_WD-1] ? {16'hffff, PROD4} : {16'h0, PROD4};

    // Registers for Products
    register # (2*IN_WD) u_reg_prod1 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_prod_1),
        .d (PROD_EXT1),
        .q (reg_prod_1_q)
    );
    register #(2*IN_WD) u_reg_prod2 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_prod_2),
        .d (PROD_EXT2),
        .q (reg_prod_2_q)
    );
    register #(2*IN_WD) u_reg_prod3 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_prod_3),
        .d (PROD_EXT3),
        .q (reg_prod_3_q)
    );
    register #(2*IN_WD) u_reg_prod4 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_prod_4),
        .d (PROD_EXT4),
        .q (reg_prod_4_q)
    );

    // Instantiate Adders
    add #(DATA_WIDTH) u_add1 (
        reg_prod_1_q,
        reg_prod_2_q,
        ADD1_OUT
    );
    add #(DATA_WIDTH) u_add2 (
        reg_prod_3_q,
        reg_prod_4_q,
        ADD2_OUT
    );
    add #(DATA_WIDTH) u_add3 (
        ADD1_OUT,
        ADD2_OUT,
        ADD3_OUT
    );

    // MUX for u_add_acc ADD_ACC_IN1
    mux2 #(DATA_WIDTH) u_mux_add_acc (
        .out (ADD_ACC_IN1),
        .in0 (ADD3_OUT),
        .in1 (reg_prod_1_q),
        .sel_i (sel_mux_add_acc)
    );

    // Accumulation Adder
    add #(DATA_WIDTH) u_add_acc (
        ADD_ACC_IN1,
        ADD_ACC_IN2,
        ADD_ACC_OUT
    );

    // Accumulator Register
    register # (DATA_WIDTH) u_reg_acc (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_reg_acc),
        .d (ADD_ACC_OUT),
        .q (ADD_ACC_IN2)
    );
    
    // Register for Output Samples
    register # (DATA_WIDTH) u_reg_out_data (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_reg_out_data),
        .d (ADD_ACC_IN2),
        .q (wdata_o)
    );

    //////////////////////////////
    // Address Calculation Logic
    /////////////////////////////

    // Adder for Address Calculation
    add #(DATA_WIDTH) u_add_addr (
        ADD_ADDR_IN1,
        ADD_ADDR_IN2,
        ADD_ADDR_OUT
    );

    // Registers for in_smpl Addr
    register # (AddrWidth) u_reg_in_smpl_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_in_smpl_addr),
        .d (nxt_in_smpl_addr),
        .q (in_smpl_addr)
    );
    register # (AddrWidth) u_reg_nxt_in_smpl_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_nxt_in_smpl_addr),
        .d (ADD_ADDR_OUT),
        .q (nxt_in_smpl_addr)
    );

    // Registers for kernel_addr
    register # (AddrWidth) u_reg_kernel_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_kernel_addr),
        .d (nxt_kernel_addr),
        .q (kernel_addr)
    );
    register # (AddrWidth) u_reg_nxt_kernel_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_nxt_kernel_addr),
        .d (ADD_ADDR_OUT),
        .q (nxt_kernel_addr)
    );

    // Registers for out_smpl_addr
    register # (AddrWidth) u_reg_out_smpl_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_out_smpl_addr),
        .d (nxt_out_smpl_addr),
        .q (out_smpl_addr)
    );
    register # (AddrWidth) u_reg_nxt_out_smpl_addr (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_nxt_out_smpl_addr),
        .d (ADD_ADDR_OUT),
        .q (nxt_out_smpl_addr)
    );

    // MUX to select bw in_smpl and kernel offsets
    mux2 #(3) u_mux_f_a_offset (
        .out (f_a_offset)
        .in0 (val_count_in_smpl_offset)
        .in1 (val_count_kernel_offset) //todo kernel offset
        .sel_i (sel_mux_f_a_offset)
    )

    // MUXes for u_add_addr inputs
    mux4 #(AddrWidth) u_mux_add_addr_in1 (
        .out (ADD_ADDR_IN1),
        .in0 (in_smpl_addr),
        .in1 (kernel_addr),
        .in2 (out_smpl_addr),
        .in3 ('h0), // todo in smple channel addressing.
        .sel_i (sel_mux_add_addr_in1)
    );

    // Instantiate Counters for offsets
    counter #(3) u_count_in_smpl_offset (
        .clk_i (clk),
        .rst_ni (rst_n),
        .en_i (en_count_in_smpl_offset),
        // .init_count_i();
        // input logic [WD-1:0] init_val_i,
        .step_sz_i ('h1),
        .limit_i ('h4),    
        .cur_count_o (val_count_in_smpl_offset)
        // .term_count_o ()
    );
    counter #(7) u_count_chnl_tile (
        .clk_i (clk),
        .rst_ni (rst_n),
        .en_i (en_count_chnl_tile),
        // .init_count_i();
        // input logic [WD-1:0] init_val_i,
        .step_sz_i ('h1),
        .limit_i (IN_TILE_SIZE),
        .cur_count_o (val_count_chnl_tile)
        // .term_count_o ()
    );
    counter #(3) u_count_kernel_offset (
        .clk_i (clk),
        .rst_ni (rst_n),
        .en_i (en_count_kernel_offset),
        // .init_count_i();
        // input logic [WD-1:0] init_val_i,
        .step_sz_i ('h1),
        .limit_i ('h4),    
        .cur_count_o (val_count_kernel_offset)
        // .term_count_o ()
    );

    ////////////////////////////
    // Control Unit
    ////////////////////////////
    typedef enum {
        IDLE,
        STATE_1,
        STATE_2,
        STATE_3,
        STATE_4,
        STATE_5,
    } STATE;

    STATE CURRENT_STATE, NEXT_STATE;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            CURRENT_STATE <= IDLE;
        end else begin
            CURRENT_STATE <= NEXT_STATE;
        end
    end

    always_comb begin
        case (CURRENT_STATE)
            IDLE: begin
                in_smpl_addr = 'd0; // hardwire in_smpl_addr = 0 todo later
                kernel_addr = 'd64; // hardwire kernel_addr = 64 todo later
                out_smpl_addr = 'd112; // hardwire out_smpl_addr = 112 todo later
                addr_o = 'd0;
                req_o = 1'b0;
                we_o = 1'b0;
                be_o = 4'b0000;
                wdata_o = 'h0;

                lat_nxt_in_smpl_addr = 1'b0;
                lat_nxt_kernel_addr = 1'b0;
                lat_nxt_out_smpl_addr = 1'b0;

                lat_in_smpl_addr = 1'b0;
                lat_kernel_addr = 1'b0;
                lat_out_smpl_addr = 1'b0;

                en_count_in_smpl_offset = 1'b0;
                en_count_chnl_tile = 1'b0;
                en_count_kernel_offset = 1'b0;

                status_reg_o = 32'h0;
                NEXT_STATE = START ? STATE_1 : IDLE; // IF START = 1, then NEXT_STATE = STATE_1 else IDLE.
            end
            STATE_1: begin // fetch in_smpl_word1 and increment in_smpl_addr by 1
                // F_A with current Address and Offset
                addr_o = in_smpl_addr;
                sel_mux_f_a_offset = 'b0; // Select in_smpl_addr offset
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                // Update Addresses
                sel_mux_add_addr_in1 = 2'b00; // Select current in_smpl_addr
                ADD_ADDR_IN2 = 'd1; // Add 1 to current in_smpl_addr
                lat_nxt_in_smpl_addr = 1'b1; // Save it as next_in_smpl_addr
                lat_nxt_kernel_addr = 1'b0;
                lat_nxt_out_smpl_addr = 1'b0;
                // Disable counts (in case comming from enabled state)
                en_count_in_smpl_offset = 1'b0;
                en_count_chnl_tile = 1'b0;
                en_count_kernel_offset = 1'b0;

                IN_PROGRESS = 1'b1;
                NEXT_STATE = STATE_2;
            end

            STATE_2: begin // Fetch kernel word 1 and increment kernel addr by 1
                // F_A with current Address and Offset
                addr_o = kernel_addr; // Apply addr for kernel
                sel_mux_f_a_offset = 'b1; // Select kernel_addr offset
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                // Update Addresses
                sel_mux_add_addr_in1 = 2'b01; // Select current kernel_addr
                ADD_ADDR_IN2 = 'd1; // Add 1 to current kernel_addr
                lat_nxt_in_smpl_addr = 1'b0;
                lat_nxt_kernel_addr = 1'b1; // Save it as next_kernel_addr
                lat_nxt_out_smpl_addr = 1'b0;

                // Save prev. updated next_addrs as current addr
                lat_in_smpl_addr = 1'b1; // Save next_in_smpl_addr as current in_smpl_addr
                lat_kernel_addr = 1'b0;
               
                IN_PROGRESS = 1'b1;
                NEXT_STATE = STATE_3;
            end
            
            STATE_3: begin // Fetch in_smpl word 2 and move to next pos (depending on offset)
                // F_A with current Address and Offset
                addr_o = in_smpl_addr;
                sel_mux_f_a_offset = 'b0; // Select in_smpl_addr offset
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                    
                //Increment and check if offset meets threshold for next in_smpl addr
                en_count_in_smpl_offset = 1'b1;
                en_count_chnl_tile = 1'b0;
                en_count_kernel_offset = 1'b0;
                if (val_count_in_smpl_offset <= 4) begin
                    sel_mux_add_addr_in1 = 2'b00; // Select current in_smpl_addr
                    ADD_ADDR_IN2 = {DATA_WIDTH{1'b1}}; // Sub 1 back to word 1 of in_smpl_addr
                    lat_nxt_in_smpl_addr = 1'b1; // Save it as next_in_smpl_addr
                end // else keep the current in_smpl_addr (1+) value
                // Save prev. updated next_addrs as current addr
                lat_in_smpl_addr = 1'b0;
                lat_kernel_addr = 1'b1; // Save next_kernel_addr as current kernel_addr

                IN_PROGRESS = 1'b1;
                NEXT_STATE = STATE_4;
            end
            STATE_4: begin // Fetch kernel word 2 and move to next pos (depending on offset)
                // F_A with current Address and Offset
                addr_o = kernel_addr; // Apply addr for kernel
                sel_mux_f_a_offset = 'b1; // Select kernel_addr offset
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                //Increment and check if offset meets threshold for next kernel addr
                en_count_in_smpl_offset = 1'b0;
                en_count_chnl_tile = 1'b1; // cannot have 2 kernel_offset assign in 1 state
                if (val_count_chnl_tile <= IN_TILE_SIZE) begin
                    sel_mux_add_addr_in1 = 2'b01; // Select current kernel_addr
                    ADD_ADDR_IN2 = {DATA_WIDTH{1'b1}}; // Sub 1 back to word 1 of kernel_addr
                    lat_nxt_kernel_addr = 1'b1; // Save it as next_kernel_addr
                end else begin // else keep the current kernel_add (1+) value
                    en_count_kernel_offset = 1'b1; // also inc kernel offset
                end
                // Save prev. updated next_addrs as current addr
                lat_in_smpl_addr = 1'b1; // Save next_in_smpl_addr as current in_smpl_addr
                lat_kernel_addr = 1'b0;
                lat_out_smpl_addr = 1'b0;

                IN_PROGRESS = 1'b1;
                NEXT_STATE = STATE_1;
            end
            // STATE_5: begin // Fetch weights from kernel_addr word (32b - 4 samples)
            //     addr_o = kernel_addr;
            //     req_o = 1'b1;
            //     we_o = 1'b0;
            //     be_o = 4'b1111;
            //     wdata_o = 'h0;

            //     en_count_in_smpl = 1'b0;
            //     en_count_wt = 1'b1;
            //     step_count_in_smpl = 8'h0;
            //     step_count_wt = 8'h1;

            //     IN_PROGRESS = 1'b1;
            //     NEXT_STATE = STATE_5;
            // end
            // STATE_5: begin
            //     init_count_in_smpl = 1'b0;
            //     init_count_wt = 1'b0;
            //     init_val_count_in_smpl = 'h0;
            //     init_val_count_wt = 'h0;
            // end
            default: begin
                NEXT_STATE = IDLE;
            end
        endcase
    end
endmodule