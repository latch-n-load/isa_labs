// Copyright 2022 EPFL
// Solderpad Hardware License, Version 2.1, see LICENSE.md for details.
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1

module sram_wrapper #(
    parameter int unsigned NumWords = 32'd1024,  // Number of Words in data array
    parameter int unsigned DataWidth = 32'd32,  // Data signal width
    // DEPENDENT PARAMETERS, DO NOT OVERWRITE!
    parameter int unsigned AddrWidth = (NumWords > 32'd1) ? $clog2(NumWords) : 32'd1
) (
    input logic clk_i,
    input logic rst_ni,
    // input ports
    input logic req_i,
    input logic we_i,
    input logic [AddrWidth-1:0] addr_i,
    input logic [31:0] wdata_i,
    input logic [3:0] be_i,
    // power manager signals that goes to the ASIC macros
    input logic pwrgate_ni,
    output logic pwrgate_ack_no,
    input logic set_retentive_ni,
    // output ports
    output logic [31:0] rdata_o
);

  assign pwrgate_ack_no = pwrgate_ni;

  // Instantiate tech-dependent modules
  // ----------------------------------
  generate
    // Built memories larger than 4kiB with multiple 4kiB banks
    if (NumWords >= 1024) begin
      localparam int unsigned NumBanks = NumWords >> 10;
      localparam int unsigned LogNumBanks = (NumBanks > 32'd1) ? $clog2(NumBanks) : 32'd1;

      logic [NumBanks-1:0] cs;

      // Chip select encoder
      always_comb begin
        cs = '0;
        cs[addr_i[AddrWidth-1-:LogNumBanks]] = 1'b1;
      end

      // SRAM banks
      for (genvar i = 0; i < NumBanks; i++) begin: gen_mem_banks
        sram_32_1024_sky130A
        `ifndef SYNTHESIS
        #(
          .DELAY    (0),
          .VERBOSE  (0),
          .T_HOLD   (0)
        )
        `endif // SYNTHESIS
        cut_i (
          .clk0   (clk_i),
          .csb0   (~cs[i]),
          .web0   (~we_i),
          .addr0  ($unsigned(addr_i[9:0])),
          .din0   (wdata_i),
          .dout0  (rdata_o)
        );
      end

    // 512B bank
    end else if (NumWords == 128) begin
      sky130_sram_0kbytes_1rw_32x128_8
      `ifndef SYNTHESIS
      #(
        .DELAY    (0),
        .VERBOSE  (0),
        .T_HOLD   (0)
      )
      `endif // SYNTHESIS
      sram_i (
        .clk0   (clk_i),
        .csb0   (~req_i),
        .web0   (~we_i),
        .addr0  ($unsigned({1'b0, addr_i[6:0]})), // ignore spare row
        .din0   (wdata_i),
        .dout0  (rdata_o)
      );
    
    // 256B bank
    end else if (NumWords == 64) begin
      sky130_sram_0kbytes_1rw_32x64_8
      `ifndef SYNTHESIS
      #(
        .DELAY    (0),
        .VERBOSE  (0),
        .T_HOLD   (0)
      )
      `endif // SYNTHESIS
      sram_i (
        .clk0   (clk_i),
        .csb0   (~req_i),
        .web0   (~we_i),
        .addr0  ($unsigned({1'b0, addr_i[5:0]})), // ignore spare row
        .din0   (wdata_i),
        .dout0  (rdata_o)
      );

    //  Unsupported memory size
    end else begin
      `ifndef SYNTHESIS
      $fatal("Unsupported memory size.");
      `endif
    end
  endgenerate

  // ----------
  // ASSERTIONS
  // ----------
  `ifndef SYNTHESIS
  // Check that the number of words is a power of 2
  mem_size: assert ((NumWords & (NumWords - 1)) == 0)
    else $error("NumWords must be a power of 2.");
  `endif // SYNTHESIS

endmodule // sram_wrapper
