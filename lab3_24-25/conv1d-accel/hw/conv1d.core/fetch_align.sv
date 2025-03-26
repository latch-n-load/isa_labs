module align (
    input clk,
    input rst_n,
    input [31:0] data_in,
    input [31:0] addr_in,
    input [31:0] smpl_wt_bound,
    input word1o2, // if word1o2 = 0, word1, else word 2
    output [31:0] in_smpl_word1_o,
    output [31:0] in_smpl_word2_o,
    output [31:0] wt_word1_o,
    output [31:0] wt_word2_o
);

reg [31:0] in_smpl_word1, in_smpl_word2, wt_word1, wt_word2;
wire logic in_smpl_ready, wt_ready;
reg [1:0] rmdr;
assign rmdr = addr_in [1:0];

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
                in_smpl_word1 <= data_in;
                in_smpl_ready <= '0;
            end else begin 
                in_smpl_word2 <= data_in;
                in_smpl_ready <= '1;
            end
    end else begin 
            if (!word1o2) begin
                wt_word1 <= data_in;
                wt_ready <= '0;
            end else begin 
                wt_word2 <= data_in;
                wt_ready <= '1;
            end
    end
end

always_comb begin
    // Default outputs
    in_smpl_word1_o = '0;
    in_smpl_word2_o = '0;
    wt_word1_o = '0;
    wt_word2_o = '0;
    if (in_smpl_ready) begin
        case (rmdr) begin
            2'h0: begin
                in_smpl_word1_o = in_smpl_word1[31:0];
                in_smpl_word2_o = {in_smpl_word2[7:0], 24'h0};
                end
            end
            2'h1 : begin
                in_smpl_word1_o = {in_smpl_word1[31:8], in_smpl_word2[7:0]};
                in_smpl_word2_o = {in_smpl_word2[15:8], 24'h0};
            end
            2'h2 : begin
                in_smpl_word1_o = {in_smpl_word1[31:16], in_smpl_word2[15:0]};
                in_smpl_word2_o = {in_smpl_word2[23:16], 24'h0};
            end
            2'h3 : begin
                in_smpl_word1_o = {in_smpl_word1[31:24], in_smpl_word2[23:0]};
                in_smpl_word2_o = {in_smpl_word2[31:24], 24'h0};
            end
            default : begin
                in_smpl_word1_o = '0;
                in_smpl_word2_o = '0;
            end
        endcase
    end

    if (wt_ready) begin
        case (rmdr) begin
            2'h0: begin
                wt_word1_o = wt_word1[31:0];
                wt_word2_o = {wt_word2[7:0], 24'h0};
                end
            end
            2'h1 : begin
                wt_word1_o = {wt_word1[31:8], wt_word2[7:0]};
                wt_word2_o = {wt_word2[15:8], 24'h0};
            end
            2'h2 : begin
                wt_word1_o = {wt_word1[31:16], wt_word2[15:0]};
                wt_word2_o = {wt_word2[23:16], 24'h0};
            end
            2'h3 : begin
                wt_word1_o = {wt_word1[31:24], wt_word2[23:0]};
                wt_word2_o = {wt_word2[31:24], 24'h0};
            end
            default: begin
                wt_word1_o = '0;
                wt_word2_o = '0;
            end
        endcase
    end
end
  


endmodule