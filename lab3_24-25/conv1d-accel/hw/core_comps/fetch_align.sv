module fetch_align #(
  parameter int unsigned AddrWidth = 32'd7
) (
  input                    clk,
  input                    rst_n,
  input start,
  input      [       31:0] data_in,
  input      [AddrWidth-1:0] addr_in,
  input      [        2:0] offset,
  input      [AddrWidth-1:0] smpl_wt_bound,
  output reg [       31:0] in_smpl_word1_o,
  output reg [       31:0] in_smpl_word2_o,
  output reg [       31:0] wt_word1_o,
  output reg [       31:0] wt_word2_o
);

  reg [31:0] in_smpl_word1, in_smpl_word2, wt_word1;
  reg in_smpl_1st_word, wt_1st_word;
  reg [31:0] in_smpl_word1_a, in_smpl_word1_b;

  // Reading
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      in_smpl_word1    <= '0;
      wt_word1         <= '0;
      in_smpl_1st_word <= 1'b1;
      wt_1st_word      <= 1'b1;
    end else if (start) begin
      if (addr_in < smpl_wt_bound) begin
      if (in_smpl_1st_word) begin
        in_smpl_word1    <= data_in;
        in_smpl_1st_word <= 1'b0;
      end else begin
        in_smpl_word1    <= in_smpl_word1;
        in_smpl_1st_word <= 1'b1;
        case (offset)
          'h0: begin
            in_smpl_word1_a <= in_smpl_word1[31:0];
            in_smpl_word2 <= {data_in[7:0], 24'h0};
          end
          'h1: begin
            in_smpl_word1_a <= {data_in[7:0], in_smpl_word1[31:8]};
            in_smpl_word2 <= {data_in[15:8], 24'h0};
          end
          'h2: begin
            in_smpl_word1_a <= {data_in[15:0], in_smpl_word1[31:16]};
            in_smpl_word2 <= {data_in[23:16], 24'h0};
          end
          'h3: begin
            in_smpl_word1_a <= {data_in[23:0], in_smpl_word1[31:24]};
            in_smpl_word2 <= {data_in[31:24], 24'h0};
          end
          default: begin
            in_smpl_word1_a <= '0;
            in_smpl_word2 <= '0;
          end
        endcase
      end
    end else begin
      if (wt_1st_word) begin
        wt_word1    <= data_in;
        wt_1st_word <= 1'b0;
      end else begin
        wt_word1    <= wt_word1;
        wt_1st_word <= 1'b1;
        case (offset)
          'h0: begin
            wt_word1_o <= wt_word1[31:0];
            wt_word2_o <= {data_in[7:0], 24'h0};
          end
          'h1: begin
            wt_word1_o <= {data_in[7:0], wt_word1[31:8]};
            wt_word2_o <= {data_in[15:8], 24'h0};
          end
          'h2: begin
            wt_word1_o <= {data_in[15:0], wt_word1[31:16]};
            wt_word2_o <= {data_in[23:16], 24'h0};
          end
          'h3: begin
            wt_word1_o <= {data_in[23:0], wt_word1[31:24]};
            wt_word2_o <= {data_in[31:24], 24'h0};
          end
          default: begin
            wt_word1_o <= '0;
            wt_word2_o <= '0;
          end
        endcase
      end
    end
    end
  end

  // Hold
  always_ff @(posedge clk or negedge rst_n) begin
    in_smpl_word1_o <= in_smpl_word1_a;
    in_smpl_word2_o <= in_smpl_word2;
  end

endmodule
 