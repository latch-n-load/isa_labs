module conv1d_dapath (
    parameter int unsigned IN_WD = 32'd8,
    parameter int unsigned OUT_WD = 32'd32,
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
    wire [OUT_WD-1:0] PROD_EXT1, PROD_EXT1, PROD_EXT1, PROD_EXT1;

    // Adder in and out
    wire [OUT_WD-1:0] ADD1_IN1, ADD1_IN2;
    wire [OUT_WD-1:0] ADD2_IN1, ADD2_IN2;
    wire [OUT_WD-1:0] ADD3_IN1, ADD3_IN2;
    wire [OUT_WD-1:0] ADD4_IN1, ADD4_IN2;
    wire [OUT_WD-1:0] ADD_ADDR_IN1, ADD_ADDR_IN2;
    wire [OUT_WD-1:0] ADD1_OUT, ADD2_OUT, ADD3_OUT, ADD4_OUT, ADD_ADDR_OUT;

    // Control signals
    wire logic lat_wt_1, lat_wt_2, lat_wt_3, lat_wt_4;
    wire logic lat_in_smpl_1, lat_in_smpl_2, lat_in_smpl_3, lat_in_smpl_4;
    wire logic lat_reg_acc;
    wire logic mux_addr_sel;

    // Counters signals
    wire logic en_count_in_smpl, init_count_in_smpl, last_in_smpl;
    wire [8:0] step_count_in_smpl, init_val_count_in_smpl, val_count_in_smpl;
    wire logic en_count_wt, init_count_wt, last_wt;
    wire [8:0] step_count_wt, init_val_count_wt, val_count_wt;

    // Intermediate signals
    wire [IN_WD-1:0] reg_wt_1_q, reg_wt_2_q, reg_wt_3_q, reg_wt_4_q; 
    wire [IN_WD-1:0] reg_in_smpl_1_q, reg_in_smpl_2_q, reg_in_smpl_3_q, reg_in_smpl_4_q;
    wire [KERNEL_SZ*2*IN_WD-1:0] PRODS;
    wire [OUT_WD-1:0] reg_acc_q;
    wire int unsigned [AddrWidth-1:0] kernel_addr ;
    wire int unsigned [AddrWidth-1:0] in_smpl_addr;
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

    assign in_smpl_addr = 'h0; // hardwire in_smpl_addr = 0 todo later
    assign kernel_addr = 'h64; // hardwire kernel_addr = 64 todo later
    
    // Registers for Weight Inputs
    register # (IN_WD) u_reg_wt_1 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_wt_1),
        .d (data_in[0:7]),
        .q (reg_wt_1_q)
    );
    register # (IN_WD) u_reg_wt_2 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_wt_2),
        .d (data_in[8:15]),
        .q (reg_wt_2_q)
    );
    register # (IN_WD) u_reg_wt_3 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_wt_3),
        .d (data_in[16:23]),
        .q (reg_wt_3_q)
    );
    register # (IN_WD) u_reg_wt_4 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_wt_4),
        .d (data_in[24:31]),
        .q (reg_wt_4_q)
    );

    // Registers for Input Samples
    register # (IN_WD) u_reg_in_smpl_1 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_in_smpl_1),
        .d (data_in[0:7]),
        .q (reg_in_smpl_1_q)
    );
    register #(IN_WD) u_reg_in_smpl_2 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_in_smpl_2),
        .d (data_in[8:15]),
        .q (reg_in_smpl_2_q)
    );
    register #(IN_WD) u_reg_in_smpl_3 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_in_smpl_3),
        .d (data_in[16:23]),
        .q (reg_in_smpl_3_q)
    );
    register #(IN_WD) u_reg_in_smpl_4 (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_in_smpl_4),
        .d (data_in[24:31]),
        .q (reg_in_smpl_4_q)
    );

    // Counter for in_samples
    counter #(AddrWidth) u_count_in_smpl (
        .clk_i (clk),
        .rst_ni (rst_n),
        .en_i (en_count_in_smpl),
        .init_count_i (init_count_in_smpl),
        .init_val_i (init_val_count_in_smpl),
        .step_sz_i (step_count_in_smpl),
        .limit_i(IN_TILE_SIZE),
        .cur_count_o(val_count_in_smpl),
        .term_count_o(last_in_smpl)
    );
    // Counter for weights
    counter #(AddrWidth) u_count_wt (
        .clk_i (clk),
        .rst_ni (rst_n),
        .en_i (en_count_wt),
        .init_count_i (init_count_wt),
        .init_val_i (init_val_count_wt),
        .step_sz_i (step_count_wt),
        .limit_i(KERNEL_SIZE),
        .cur_count_o(val_count_wt),
        .term_count_o(last_wt)
    );

    assign MULT1_IN1 = reg_wt_q [7:0];
    assign MULT1_IN2 = reg_in_smpl_q [7:0];

    assign MULT2_IN1 = reg_wt_q [15:8];
    assign MULT2_IN2 = reg_in_smpl_q [15:8];

    assign MULT3_IN1 = reg_wt_q [23:16];
    assign MULT3_IN2 = reg_in_smpl_q [23:16];

    assign MULT4_IN1 = reg_wt_q [31:24];
    assign MULT4_IN2 = reg_in_smpl_q [31:24];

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
    assign PROD_EXT1 = PROD1[2*IN_WD-1] ? {16'd65535, PROD1} : {16'd0, PROD1};
    assign PROD_EXT2 = PROD2[2*IN_WD-1] ? {16'd65535, PROD2} : {16'd0, PROD2};
    assign PROD_EXT3 = PROD3[2*IN_WD-1] ? {16'd65535, PROD3} : {16'd0, PROD3};
    assign PROD_EXT4 = PROD4[2*IN_WD-1] ? {16'd65535, PROD4} : {16'd0, PROD4};

    assign ADD1_IN1 = PROD_EXT1; 
    assign ADD1_IN2 = PROD_EXT2;
    assign ADD2_IN1 = PROD_EXT3;
    assign ADD2_IN2 = PROD_EXT4;

    assign ADD1_IN2 = reg_in_smpl_q [7:0]; 
    assign ADD2_IN2 = reg_in_smpl_q [15:8];
    assign ADD3_IN2 = reg_in_smpl_q [23:16];
    assign ADD4_IN2 = reg_in_smpl_q [31:24];


    // Instantiate Adders
    add #(OUT_WD) u_add1 (
        ADD1_IN1,
        ADD1_IN2,
        ADD1_OUT
    );
    add #(OUT_WD) u_add2 (
        ADD2_IN1,
        ADD2_IN2,
        ADD2_OUT
    );
    add #(OUT_WD) u_add3 (
        ADD3_IN1,
        ADD3_IN2,
        ADD3_OUT
    );
    add #(OUT_WD) u_add4 (
        ADD4_IN1,
        ADD4_IN2,
        ADD4_OUT
    );
    add #(OUT_WD) u_add_addr (
        ADD_ADDR_IN1,
        ADD_ADDR_IN2,
        ADD_ADDR_OUT
    );

    // MUX for u_add5 inputs
    mux4 #(AddrWidth) u_mux_addr (
        .out (ADD_ADDR_IN1),
        .in0 (in_smpl_addr),
        .in1 (kernel_addr),
        .in2 (out_smpl_addr),
        .in3 ('h0), // todo in smple channel addressing.
        .sel_i (mux_addr_sel)
    )   

    // Accumulator Register for Output Samples
    register # (OUT_WD) u_reg_acc (
        .clk (clk),
        .rst_n (rst_n),
        .en (lat_reg_acc),
        .d (), //todo 
        .q () //todo
    );

    // Control Unit
    typedef enum {
        IDLE,
        FETCH_IN_SMPL,
        FETCH_WT,
        FETCH_WT,
        FETCH_WT,
        STATE_4,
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
                addr_o = 'h0;
                req_o = 1'b0;
                we_o = 1'b0;
                be_o = 4'b0000;
                wdata_o = 'h0;
                lat_in_smpl_1 = 1'b0;
                lat_in_smpl_2 = 1'b0;
                lat_in_smpl_3 = 1'b0;
                lat_in_smpl_4 = 1'b0;
                lat_wt_1 = 1'b0;
                lat_wt_2 = 1'b0;
                lat_wt_3 = 1'b0;
                lat_wt_4 = 1'b0;
                en_count_in_smpl = 1'b0;
                en_count_wt = 1'b0;
                step_count_in_smpl = 8'h0;
                step_count_wt = 8'h0;
                init_count_in_smpl = 1'b1;
                init_count_wt = 1'b1;
                init_val_count_in_smpl = 8'h0;
                init_val_count_wt = 8'h0;

                status_reg_o = 32'h0;
                NEXT_STATE = START ? FETCH_IN_SMPL : IDLE; // IF START = 1, then NEXT_STATE = FETCH_IN_SMPL else IDLE.
            end
            FETCH_IN_SMPL: begin // fetch input samples from in_smpl_addr word (32b - 4 samples)
                addr_o = in_smpl_addr;
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                lat_in_smpl_1 = 1'b1;
                lat_in_smpl_2 = 1'b1;
                lat_in_smpl_3 = 1'b1;
                lat_in_smpl_4 = 1'b1;
                lat_wt_1 = 1'b0;
                lat_wt_2 = 1'b0;
                lat_wt_3 = 1'b0;
                lat_wt_4 = 1'b0;
                en_count_in_smpl = 1'b1;
                en_count_wt = 1'b0;
                step_count_in_smpl = 'h4;
                step_count_wt = 'h0;
                init_count_in_smpl = 1'b0;
                init_count_wt = 1'b0;
                init_val_count_in_smpl = 'h0;
                init_val_count_wt = 'h0;

                IN_PROGRESS = 1'b1;
                NEXT_STATE = FETCH_WT;
            end
            FETCH_WT: begin // Fetch weights from kernel_addr word (32b - 4 samples)
                addr_o = kernel_addr;
                req_o = 1'b1;
                we_o = 1'b0;
                be_o = 4'b1111;
                wdata_o = 'h0;
                lat_in_smpl_1 = 1'b0;
                lat_in_smpl_2 = 1'b0;
                lat_in_smpl_3 = 1'b0;
                lat_in_smpl_4 = 1'b0;
                lat_wt_1 = 1'b1;
                lat_wt_2 = 1'b1;
                lat_wt_3 = 1'b1;
                lat_wt_4 = 1'b1;
                en_count_in_smpl = 1'b0;
                en_count_wt = 1'b1;
                step_count_in_smpl = 8'h0;
                step_count_wt = 8'h4;
                init_count_in_smpl = 1'b0;
                init_count_wt = 1'b0;
                init_val_count_in_smpl = 8'h0;
                init_val_count_wt = 8'h0;

                IN_PROGRESS = 1'b1;
                NEXT_STATE = STATE_3;
            end
            STATE_3: begin // Get remaining input samples and weights
                addr_o = in_smpl_addr

                NEXT_STATE = END ? IDLE : STATE_4;
            end
            STATE_4: begin
                ENW       = 1'b0;
                ENI       = 1'b0;
                ENAO      = 1'b1;
                SELAO     = 2'b01;
                NEXT_STATE = STATE_5;
            end
            STATE_5: begin
                ENW       = 1'b0;
                ENI       = 1'b0;
                ENAO      = 1'b1;
                SELAO     = 2'b10;
                NEXT_STATE = FETCH_IN_SMPL;
            end
            default: begin
                lat_in_smpl_1 = 1'b0;
                lat_in_smpl_2 = 1'b0;
                lat_in_smpl_3 = 1'b0;
                lat_in_smpl_4 = 1'b0;
                lat_wt_1 = 1'b0;
                lat_wt_2 = 1'b0;
                lat_wt_3 = 1'b0;
                lat_wt_4 = 1'b0;
                NEXT_STATE = IDLE;
            end
        endcase
    end
endmodule