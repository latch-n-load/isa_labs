module align (
    input clk,
    input rst_n,
    input [31:0] data_in,
    input [31:0] addr_in,
    input [31:0] smpl_wt_bound,
    input word1o2, // if word1o2 = 0, word1, else word 2
    output reg [31:0] in_smpl_word1_o,
    output reg [31:0] in_smpl_word2_o,
    output reg [31:0] wt_word1_o,
    output reg [31:0] wt_word2_o
);

reg [31:0] in_smpl_word1, wt_word1, in_smpl_word2, wt_word2;
reg in_smpl_ready, wt_ready;
wire [1:0] offset = addr_in [1:0];
reg [31:0] in_smpl_word1_a, in_smpl_word1_b, in_smpl_word1_c;
reg [31:0] in_smpl_word2_a, in_smpl_word2_b;
reg [31:0] wt_word1_a;

// Reading
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        in_smpl_word1 <= '0;
        in_smpl_word2 <= '0;
        wt_word1 <= '0;
        wt_word2 <= '0;
        in_smpl_ready <= '0;
        wt_ready <= '0;
    end else if (addr_in < smpl_wt_bound) begin
            if (!word1o2) begin
                in_smpl_ready <= '0;
                wt_ready <= '0;
                in_smpl_word1 <= data_in;
            end else begin 
                in_smpl_word1 <= in_smpl_word1;
                case (offset)
                    2'h0: begin
                        in_smpl_word1_a <= in_smpl_word1[31:0];
                        in_smpl_word2_a <= {24'h0, data_in[7:0]};
                    end
                    2'h1 : begin
                        in_smpl_word1_a <= {in_smpl_word1[31:8], data_in[7:0]};
                        in_smpl_word2_a <= {24'h0, data_in[15:8]};
                    end
                    2'h2 : begin
                        in_smpl_word1_a <= {in_smpl_word1[31:16], data_in[15:0]};
                        in_smpl_word2_a <= {24'h0, data_in[23:16]};
                    end
                    2'h3 : begin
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
            if (!word1o2) begin
                wt_ready <= '0;
                in_smpl_ready <= '0;
                wt_word1 <= data_in;
            end else begin 
                wt_word1 <= wt_word1;
                case (offset)
                    2'h0: begin
                        wt_word1_o <= wt_word1[31:0];
                        wt_word2_o <= {24'h0, data_in[7:0]};
                    end
                    2'h1 : begin
                        wt_word1_o <= {wt_word1[31:8], data_in[7:0]};
                        wt_word2_o <= {24'h0, data_in[15:8]};
                    end
                    2'h2 : begin
                        wt_word1_o <= {wt_word1[31:16], data_in[15:0]};
                        wt_word2_o <= {24'h0, data_in[23:16]};
                    end
                    2'h3 : begin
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