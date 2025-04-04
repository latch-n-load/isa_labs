module fetch_align #(
    parameter int unsigned AddrWidth = 32'd7
)(
    input clk,
    input rst_n,
    input [31:0] data_in,
    input [AddrWidth:0] addr_in,
    input [2:0] offset,
    input [AddrWidth:0] smpl_wt_bound,
    output reg [31:0] in_smpl_word1_o,
    output reg [31:0] in_smpl_word2_o,
    output reg [31:0] wt_word1_o,
    output reg [31:0] wt_word2_o
);

reg [31:0] in_smpl_word1, wt_word1;
reg in_smpl_1st_word, wt_1st_word;
reg [31:0] in_smpl_word1_a, in_smpl_word1_b;
reg [31:0] in_smpl_word2_a;

// Reading
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        in_smpl_word1 <= '0;
        wt_word1 <= '0;
        in_smpl_1st_word <= 1'b1;
        wt_1st_word <= 1'b1;
    end else if (addr_in < smpl_wt_bound) begin
            if (in_smpl_1st_word) begin
                in_smpl_word1 <= data_in;
                in_smpl_1st_word <= 1'b0;
            end else begin 
                in_smpl_word1 <= in_smpl_word1;
                in_smpl_1st_word <= 1'b1;
                case (offset)
                    'h0: begin
                        in_smpl_word1_a <= in_smpl_word1[31:0];
                        in_smpl_word2_a <= {24'h0, data_in[7:0]};
                    end
                    'h1 : begin
                        in_smpl_word1_a <= {in_smpl_word1[31:8], data_in[7:0]};
                        in_smpl_word2_a <= {24'h0, data_in[15:8]};
                    end
                    'h2 : begin
                        in_smpl_word1_a <= {in_smpl_word1[31:16], data_in[15:0]};
                        in_smpl_word2_a <= {24'h0, data_in[23:16]};
                    end
                    'h3 : begin
                        in_smpl_word1_a <= {in_smpl_word1[31:24], data_in[23:0]};
                        in_smpl_word2_a <= {24'h0, data_in[31:24]};
                    end
                    default : begin
                        in_smpl_word1_a <= '0;
                        in_smpl_word2_a <= '0;
                    end
                endcase
            end
    end else begin 
            if (wt_1st_word) begin
                wt_word1 <= data_in;
                wt_1st_word <= 1'b0;
            end else begin 
                wt_word1 <= wt_word1;
                wt_1st_word <= 1'b1;
                case (offset)
                    'h0: begin
                        wt_word1_o <= wt_word1[31:0];
                        wt_word2_o <= {24'h0, data_in[7:0]};
                    end
                    'h1 : begin
                        wt_word1_o <= {wt_word1[31:8], data_in[7:0]};
                        wt_word2_o <= {24'h0, data_in[15:8]};
                    end
                    'h2 : begin
                        wt_word1_o <= {wt_word1[31:16], data_in[15:0]};
                        wt_word2_o <= {24'h0, data_in[23:16]};
                    end
                    'h3 : begin
                        wt_word1_o <= {wt_word1[31:24], data_in[23:0]};
                        wt_word2_o <= {24'h0, data_in[31:24]};
                    end
                    default: begin
                        wt_word1_o <= '0;
                        wt_word2_o <= '0;
                    end
                endcase
            end
    end
end

// Hold
always_ff @(posedge clk or negedge rst_n) begin
        in_smpl_word1_b <= in_smpl_word1_a;
        in_smpl_word1_o <= in_smpl_word1_b;
        in_smpl_word2_o <= in_smpl_word2_a;
end

endmodule
