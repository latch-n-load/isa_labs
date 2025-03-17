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
// File: conv1d.sv
// Author(s):
//   Luigi Giuffrida
//   Michele Caon
// Date: 08/11/2024
// Description: conv1d accelerator top module

module conv1d (
  // edit-aa
  parameter int unsigned INPUT_WIDTH = 32'd8,
  parameter int unsigned FILTER_WEIGHT_WIDTH = 32'd8,
  parameter int unsigned OUTPUT_WIDTH = 32'd32,
  parameter int unsigned KERNEL_SIZE = 32'd5
  // edit-aa
) (
  /* verilator lint_off UNUSED */  // TODO: Remove this line when the signal is used
  input logic clk_i,
  input logic rst_ni,

  // Interface towards internal memory
  input  conv1d_obi_pkg::obi_req_t  mem_req_i,
  output conv1d_obi_pkg::obi_resp_t mem_rsp_o

  // TODO: add here other interface signals (e.g., from the config. registers)
  // edit-aa
  output  conv1d_reg_pkg::reg_req_t reg_req_o;
  input   conv1d_reg_pkg::reg_resp_t reg_rsp_o;
  // edit-aa
);
  // PARAMETERS
  localparam int unsigned NumWords = 32'd128;  // DO NOT CHANGE THIS!
  localparam int unsigned AddrWidth = (NumWords > 32'd1) ? unsigned'($clog2(NumWords)) : 32'd1;

  // INTERNAL SIGNALS
  // ----------------
  // Memory multiplexer signals
  conv1d_sram_pkg::sram_req_t int_mem_req, ext_mem_req, mem_req;
  conv1d_sram_pkg::sram_rsp_t mem_rsp;
  logic                       ext_mem_gnt;

  // ---------------------
  // INTERNAL ARCHITECTURE
  // ---------------------
  // TODO: write here your code, you are encouraged to use a hierarchical (but not too hierarchical) approach.
  // The internal memory available to the accelerator as a data buffer has been
  // already instantiated below.

  // TODO: connect the following signal to the accelerator's memory request
  // generation logic.
  assign int_mem_req = '{req: '0, we: '0, be: '0, addr: '0, wdata: '0};

  // ==========================
  // edit-aa: conv1d architecture
  // ==========================
  logic [7:0]  input_data [4];  // 4 input samples (8-bit each)
  logic [7:0]  weight_data [4]; // 4 filter coefficients (8-bit each)
  logic [31:0] mac_result;      // MAC result (32-bit)

  // 4 multipliers and 5 adders
  logic [15:0] mul_result [4];  // Multiplier results (8-bit * 8-bit = 16-bit)
  logic [31:0] acc_result [5];  // Accumulator results (32-bit)

  // MAC computation
  always_comb begin
      for (int i = 0; i < 4; i++) begin
          mul_result[i] = input_data[i] * weight_data[i]; // Multiply
      end
      acc_result[0] = mul_result[0] + mul_result[1];     // Add
      acc_result[1] = mul_result[2] + mul_result[3];     // Add
      acc_result[2] = acc_result[0] + acc_result[1];     // Accumulate
      acc_result[3] = acc_result[2] + mac_result;        // Accumulate
      mac_result = acc_result[3];                       // Final result
  end

  // Internal memory
  // ---------------
  // Internal memory request multiplexer
  // Because the same, single-port memory must be accessed both through the
  // GR-HEEP bus (host CPU/DMA) and by the accelerator internal hardware, a
  // multiplexer is used to arbitrate between the two.
  // TODO: change the following assignment to be low when the internal memory is
  // being used by the accelerator, so that external requests are not granted npr
  // propagated to the memory instance.
  assign ext_mem_gnt = 1'b1;

  // Internal memory multiplexer
  always_comb begin : mem_req_mux
    if (ext_mem_gnt) begin
      mem_req = ext_mem_req;
    end else begin
      mem_req = int_mem_req;
    end
  end

  // OBI to SRAM bridge
  conv1d_obi_to_sram_gnt #(
    .obi_req_t (conv1d_obi_pkg::obi_req_t),
    .obi_resp_t(conv1d_obi_pkg::obi_resp_t),
    .sram_req_t(conv1d_sram_pkg::sram_req_t),
    .sram_rsp_t(conv1d_sram_pkg::sram_rsp_t)
  ) u_obi_bridge (
    .clk_i     (clk_i),
    .rst_ni    (rst_ni),
    .obi_req_i (mem_req_i),
    .obi_rsp_o (mem_rsp_o),
    .sram_req_o(ext_mem_req),
    .sram_gnt_i(ext_mem_gnt),
    .sram_rsp_i(mem_rsp)
  );

  // Internal memory instance
  // NOTE: you may choose to instantiate two internal memories, each half the
  // size of this one (i.e., 64 words as the first parameter) to implement
  // double buffering.
  conv1d_sram_wrapper #(
    .NUM_WORDS (NumWords),
    .DATA_WIDTH(32'd32)
  ) u_internal_mem (
    .clk_i  (clk_i),
    .rst_ni (rst_ni),
    .req_i  (mem_req.req),
    .we_i   (mem_req.we),
    .addr_i (mem_req.addr[AddrWidth+2-1:2]),
    .wdata_i(mem_req.wdata),
    .be_i   (mem_req.be),
    .rdata_o(mem_rsp.rdata)
  );

endmodule
