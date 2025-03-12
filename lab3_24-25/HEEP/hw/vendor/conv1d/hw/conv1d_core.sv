/* verilator lint_off DECLFILENAME */
/* verilator lint_off PINMISSING */
module FF (
  input      d,
  input      clk,
  input      rst_n,
  output reg q
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) q <= 1'b0;
    else q <= d;
  end
endmodule

module Register #(
  parameter N = 8
) (
  input      [N-1:0] d,
  input              en,
  input              clr,
  input              clk,
  input              rst_n,
  output reg [N-1:0] q
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) q <= '0;
    else begin
      if (clr) q <= '0;
      else if (en) q <= d;
    end
  end
endmodule

module mymux2 #(
  parameter N = 7
) (
  output [N-1:0] Z,
  input  [N-1:0] A,
  input  [N-1:0] B,
  input          sel
);

  reg [N-1:0] Z_temp;
  always_comb begin
    case (sel)
      1'b0: Z_temp = A;
      1'b1: Z_temp = B;
    endcase
  end
  assign Z = Z_temp;
endmodule

module mymux4 #(
  parameter N = 8
) (
  output [N-1:0] Z,
  input  [N-1:0] A,
  input  [N-1:0] B,
  input  [N-1:0] C,
  input  [N-1:0] D,
  input  [  1:0] sel
);

  reg [N-1:0] Z_temp;
  always_comb begin
    case (sel)
      2'b00: Z_temp = A;
      2'b01: Z_temp = B;
      2'b10: Z_temp = C;
      2'b11: Z_temp = D;
    endcase
  end
  assign Z = Z_temp;
endmodule

module cnt_norm #(

  // Copyright 2024 Politecnico di Torino.
  // Copyright and related rights are licensed under the Solderpad Hardware
  // License, Version 2.0 (the "License"); you may not use this file except in
  // compliance with the License. You may obtain a copy of the License at
  // http://solderpad.org/licenses/SHL-2.0. Unless required by applicable law
  // or agreed to in writing, software, hardware and materials distributed under
  // this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
  // CONDITIONS OF ANY KIND, either express or implied. See the License for the
  // specific language governing permissions and limitations under the License.
  //
  // Author(s):
  //   Luigi Giuffrida
  //   Michele Caon
  //  (modified by Lucas Ferreira)
  // Date: 08/11/2024
  // Description: Simple up counter with programmable threshold 

  // Counter bitwidth
  parameter int W = 7
) (
  input logic clk_i,
  input logic rst_ni,

  input  logic         en_i,      // counter enable
  input  logic         ld_i,      // counter load
  input  logic [W-1:0] ld_val_i,  // value to load
  input  logic [W-1:0] thr_i,     // counter threshold
  output logic [W-1:0] cnt_o,     // current counter value
  output logic         tc_o       // threshold crossed
);
  // INTERNAL SIGNALS
  logic [W-1:0] cnt_val;  // current counter value
  logic         tc;  // terminal count

  // COUNTER LOGIC
  always_ff @(posedge clk_i or negedge rst_ni) begin  // asynchronous reset
    if (!rst_ni) cnt_val <= 'h0;
    else begin  // synchronous clear and count
      if (ld_i) cnt_val <= ld_val_i;
      else if (en_i) begin
        if (tc) cnt_val <= 'h0;
        else cnt_val <= cnt_val + 'h1;
      end
    end
  end

  assign tc    = (cnt_val == thr_i);

  // OUTPUT ASSIGNMENTS
  assign cnt_o = cnt_val;
  assign tc_o  = tc;
endmodule

module cnt_add #(

  // Copyright 2024 Politecnico di Torino.
  // Copyright and related rights are licensed under the Solderpad Hardware
  // License, Version 2.0 (the "License"); you may not use this file except in
  // compliance with the License. You may obtain a copy of the License at
  // http://solderpad.org/licenses/SHL-2.0. Unless required by applicable law
  // or agreed to in writing, software, hardware and materials distributed under
  // this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
  // CONDITIONS OF ANY KIND, either express or implied. See the License for the
  // specific language governing permissions and limitations under the License.
  //
  // Author(s):
  //   Luigi Giuffrida
  //   Michele Caon
  //  (modified by Lucas Ferreira)
  // Date: 08/11/2024
  // Description: Simple up counter with programmable threshold and step size

  // Counter bitwidth
  parameter int W = 7,
  // Step bitwidth
  parameter int S = 7
) (
  input logic clk_i,
  input logic rst_ni,

  input  logic         en_i,      // counter enable
  input  logic         ld_i,      // counter load
  input  logic [S-1:0] step_i,    // counter step size 
  input  logic [W-1:0] ld_val_i,  // value to load
  input  logic [W-1:0] thr_i,     // counter threshold
  output logic [W-1:0] cnt_o,     // current counter value
  output logic         tc_o       // threshold crossed
);
  // INTERNAL SIGNALS
  logic [W-1:0] cnt_val;  // current counter value
  logic         tc;  // terminal count

  // COUNTER LOGIC
  always_ff @(posedge clk_i or negedge rst_ni) begin  // asynchronous reset
    if (!rst_ni) cnt_val <= 'h0;
    else begin  // synchronous clear and count
      if (ld_i) cnt_val <= ld_val_i;
      else if (en_i) begin
        if (tc) cnt_val <= 'h0;
        else cnt_val <= cnt_val + step_i;
      end
    end
  end

  assign tc    = (cnt_val == thr_i);

  // OUTPUT ASSIGNMENTS
  assign cnt_o = cnt_val;
  assign tc_o  = tc;
endmodule

typedef enum {
  IDLEX,
  S0,
  S1,
  S2,
  S3,
  S4
} State;

module FSM (
  input  logic       clk,
  rstN,
  START,
  END,
  output logic       ENW,
  ENI,
  ENAO,
  output logic [1:0] SELAO
);

  State state, stateNext;

  always_ff @(posedge clk or negedge rstN) begin
    if (!rstN) begin
      state <= IDLEX;
    end else begin
      state <= stateNext;
    end
  end

  always_comb begin
    case (state)
      IDLEX: begin
        ENW       = 1'b0;
        ENI       = 1'b0;
        ENAO      = 1'b0;
        SELAO     = 2'b00;
        stateNext = START ? S0 : IDLEX;
      end
      S0: begin
        ENW       = 1'b1;
        ENI       = 1'b0;
        ENAO      = 1'b1;
        SELAO     = 2'b11;
        stateNext = S1;
      end
      S1: begin
        ENW       = 1'b0;
        ENI       = 1'b1;
        ENAO      = 1'b0;
        SELAO     = 2'b00;
        stateNext = S2;
      end
      S2: begin
        ENW       = 1'b0;
        ENI       = 1'b0;
        ENAO      = 1'b1;
        SELAO     = 2'b00;
        stateNext = END ? IDLEX : S3;
      end
      S3: begin
        ENW       = 1'b0;
        ENI       = 1'b0;
        ENAO      = 1'b1;
        SELAO     = 2'b01;
        stateNext = S4;
      end
      S4: begin
        ENW       = 1'b0;
        ENI       = 1'b0;
        ENAO      = 1'b1;
        SELAO     = 2'b10;
        stateNext = S0;
      end
      default: begin
        ENW       = 1'b0;
        ENI       = 1'b0;
        ENAO      = 1'b0;
        SELAO     = 2'b00;
        stateNext = IDLEX;
      end
    endcase
  end

endmodule

module SRff (
  input  logic clk,
  s,
  r,
  output reg   q
);

  always_ff @(posedge clk) begin

    if (s == 1) begin
      q <= 1;
    end else if (r == 1) begin
      q <= 0;
    end else if (s == 0 & r == 0) begin
      q <= q;
    end
  end

endmodule

module Multiplier #(
  parameter N = 8
) (
  input  signed     [  N-1:0] IN1,
  input  signed     [  N-1:0] IN2,
  output reg signed [2*N-1:0] OUT
);

  always @(IN1 or IN2) begin
    OUT = IN1 * IN2;
  end

endmodule

module Adder #(
  parameter N = 32
) (
  input      [N-1:0] IN1,
  input      [N-1:0] IN2,
  output reg [N-1:0] OUT
);

  always @(IN1 or IN2) begin
    OUT = IN1 + IN2;
  end

endmodule

module Adder_signed #(
  parameter N = 32
) (
  input  signed     [N-1:0] IN1,
  input  signed     [N-1:0] IN2,
  output reg signed [N-1:0] OUT
);

  always @(IN1 or IN2) begin
    OUT = IN1 + IN2;
  end

endmodule

module conv1d_core (
  input         clk_i,
  input         rst_ni,
  input         START,
  input  [26:0] counter_values,
  input  [31:0] sram_data,
  output [ 1:0] running,
  output [ 1:0] done,
  output        req,
  output        we,
  output [ 3:0] be,
  output [ 6:0] addr,
  output [31:0] wdata
);

  wire [7:0] R1W, R1I, R2W, R2I, R3W, R3I, R4W, R4I;
  wire [15:0] prod1, prod2, prod3, prod4, prod;
  wire [31:0] prod_extended, sum, acc_sum;
  wire [1:0] SELAO;
  wire [6:0] CNT1, CNT2, ADDRO, ADDRmux, CNTsum;
  wire ENI, ENW, ENAO, RSTAO, ENO, END, we_int, run, CE1, CE2, CE3, EN1, EN2, ffo1, ffo2, sro1;
  assign be      = 4'b1111;
  assign we      = we_int;
  assign done    = {END, END | START};
  assign running = {run & (~END), run};
  assign req     = run;
  assign EN1     = CE1 & CE2;
  assign EN2     = EN1 & CE3;

  assign RSTAO   = ENO;
  assign END     = sro1 & we_int;

  // Processing unit 

  Register R1 (
    sram_data[31:24],
    ENW,
    1'b0,
    clk_i,
    rst_ni,
    R1W
  );
  Register R2 (
    sram_data[31:24],
    ENI,
    1'b0,
    clk_i,
    rst_ni,
    R1I
  );
  Register R3 (
    sram_data[23:16],
    ENW,
    1'b0,
    clk_i,
    rst_ni,
    R2W
  );
  Register R4 (
    sram_data[23:16],
    ENI,
    1'b0,
    clk_i,
    rst_ni,
    R2I
  );
  Register R5 (
    sram_data[15:8],
    ENW,
    1'b0,
    clk_i,
    rst_ni,
    R3W
  );
  Register R6 (
    sram_data[15:8],
    ENI,
    1'b0,
    clk_i,
    rst_ni,
    R3I
  );
  Register R7 (
    sram_data[7:0],
    ENW,
    1'b0,
    clk_i,
    rst_ni,
    R4W
  );
  Register R8 (
    sram_data[7:0],
    ENI,
    1'b0,
    clk_i,
    rst_ni,
    R4I
  );

  Multiplier M1 (
    R1W,
    R1I,
    prod1
  );
  Multiplier M2 (
    R2W,
    R2I,
    prod2
  );
  Multiplier M3 (
    R3W,
    R3I,
    prod3
  );
  Multiplier M4 (
    R4W,
    R4I,
    prod4
  );

  mymux4 #(16) MX2 (
    prod,
    prod1,
    prod2,
    prod3,
    prod4,
    SELAO
  );
  assign prod_extended = prod[15] ? {16'd65535, prod} : {16'd0, prod};
  Adder_signed A1 (
    prod_extended,
    acc_sum,
    sum
  );
  Register #(32) R9 (
    sum,
    ENAO,
    RSTAO,
    clk_i,
    rst_ni,
    acc_sum
  );
  Register #(32) R10 (
    acc_sum,
    ENO,
    1'b0,
    clk_i,
    rst_ni,
    wdata
  );

  // Counter unit

  SRff SR1 (
    clk_i,
    START,
    END,
    run
  );

  cnt_norm C1 (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .en_i    (run),
    .ld_i    (START),
    .ld_val_i(7'd1),
    .thr_i   ('d4),
    .tc_o    (CE1)
  );
  cnt_norm C2 (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .en_i    (CE1),
    .ld_i    (START),
    .ld_val_i('0),
    .thr_i   (counter_values[19:13]),
    .cnt_o   (CNT1),
    .tc_o    (CE2)
  );
  cnt_add C3 (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .en_i    (EN1),
    .ld_i    (START),
    .ld_val_i('0),
    .step_i  (counter_values[26:20]),
    .thr_i   (counter_values[12:6]),
    .cnt_o   (CNT2),
    .tc_o    (CE3)
  );
  cnt_norm C4 (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .en_i    (we_int),
    .ld_i    (START),
    .ld_val_i('0),
    .thr_i   (7'b1111111),
    .cnt_o   (ADDRO)
  );

  Adder #(7) A2 (
    CNT1,
    ADDRmux,
    CNTsum
  );

  FF F1 (
    EN1,
    clk_i,
    rst_ni,
    ffo1
  );
  FF F2 (
    ffo1,
    clk_i,
    rst_ni,
    ffo2
  );
  FF F3 (
    ffo2,
    clk_i,
    rst_ni,
    ENO
  );
  FF F4 (
    ENO,
    clk_i,
    rst_ni,
    we_int
  );

  SRff SR2 (
    clk_i,
    EN2,
    START,
    sro1
  );

  mymux2 MX3 (
    ADDRmux,
    {1'b1, counter_values[5:0]},
    CNT2,
    ENW
  );
  mymux2 MX4 (
    addr,
    CNTsum,
    ADDRO,
    we_int
  );

  // Control unit

  FSM CU (
    clk_i,
    rst_ni,
    run,
    END,
    ENW,
    ENI,
    ENAO,
    SELAO
  );

endmodule
/* verilator lint_on DECLFILENAME */
/* verilator lint_on PINMISSING */
